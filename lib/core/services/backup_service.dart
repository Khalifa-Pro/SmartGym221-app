import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:path_provider/path_provider.dart';

import '../database/app_database.dart';
import '../database/sql.dart';
import '../security/secrets.dart';
import '../utils/format.dart';

/// Format du fichier externe : « SGBK1 », sel (16 octets), puis contenu
/// chiffré en AES-256-GCM, qui détecte toute altération.
class BackupService {
  const BackupService(this.db);

  final AppDatabase db;

  static final _magic = utf8.encode('SGBK1');
  static final _mediaName = RegExp(r'^[a-f0-9]+\.jpg$');

  static Future<String> _folder() async =>
      (await getApplicationDocumentsDirectory()).path;

  Future<SecretKey> _key(String password, List<int> salt) => Pbkdf2(
        macAlgorithm: Hmac.sha256(),
        iterations: 100000,
        bits: 256,
      ).deriveKey(
          secretKey: SecretKey(utf8.encode(password)), nonce: salt);

  /// Copie cohérente de la base, même pendant son utilisation.
  Future<File> _snapshot(String path) async {
    final file = File(path);
    if (await file.exists()) await file.delete();
    await db.customStatement('VACUUM INTO ?', [path]);
    return file;
  }

  Future<void> _record(String name, List<int> bytes, bool automatic) async {
    final hash = await Sha256().hash(bytes);
    await db.insert(
      '''INSERT INTO backup_history
         (file_name, checksum, is_automatic, created_at)
         VALUES (?, ?, ?, ?)''',
      [name, base64Encode(hash.bytes), automatic ? 1 : 0, nowSeconds()],
    );
  }

  /// Une copie locale par jour ; les sept dernières sont gardées.
  Future<void> automatic() async {
    final folder = Directory('${await _folder()}/backups');
    await folder.create(recursive: true);
    final name = 'auto-${isoDate(DateTime.now())}.sqlite';
    if (await File('${folder.path}/$name').exists()) return;
    final file = await _snapshot('${folder.path}/$name');
    await _record(name, await file.readAsBytes(), true);
    final old = await localCopies();
    for (final extra in old.skip(7)) {
      await extra.delete();
    }
  }

  static Future<List<File>> localCopies() async {
    final folder = Directory('${await _folder()}/backups');
    if (!await folder.exists()) return [];
    return folder.listSync().whereType<File>().toList()
      ..sort((a, b) => b.path.compareTo(a.path));
  }

  Future<File> exportEncrypted(String password) async {
    final temporary = (await getTemporaryDirectory()).path;
    final copy = await _snapshot('$temporary/copie.sqlite');
    final media = <String, String>{};
    final mediaFolder = Directory('${await _folder()}/media');
    if (await mediaFolder.exists()) {
      for (final file in mediaFolder.listSync().whereType<File>()) {
        media[file.uri.pathSegments.last] =
            base64Encode(await file.readAsBytes());
      }
    }
    final content = utf8.encode(jsonEncode({
      'db': base64Encode(await copy.readAsBytes()),
      'media': media,
    }));
    await copy.delete();
    final salt = utf8.encode(randomHex(8));
    final box = await AesGcm.with256bits()
        .encrypt(content, secretKey: await _key(password, salt));
    final name = 'smartgym-${isoDate(DateTime.now())}.sgbk';
    final bytes = [..._magic, ...salt, ...box.concatenation()];
    final file = await File('$temporary/$name').writeAsBytes(bytes);
    await _record(name, bytes, false);
    return file;
  }

  /// Vérifie le fichier puis prépare la restauration, appliquée au prochain
  /// démarrage. Les données actuelles ne sont pas touchées ici.
  Future<void> prepareImport(Uint8List bytes, String password) async {
    if (bytes.length < 50 || utf8.decode(bytes.sublist(0, 5),
            allowMalformed: true) != 'SGBK1') {
      throw StateError("Ce fichier n'est pas une sauvegarde SMARTGYM.");
    }
    final Map<String, dynamic> content;
    try {
      final box = SecretBox.fromConcatenation(bytes.sublist(21),
          nonceLength: 12, macLength: 16);
      final clear = await AesGcm.with256bits().decrypt(box,
          secretKey: await _key(password, bytes.sublist(5, 21)));
      content = jsonDecode(utf8.decode(clear)) as Map<String, dynamic>;
    } on SecretBoxAuthenticationError {
      throw StateError('Mot de passe incorrect ou fichier altéré.');
    }
    final folder = await _folder();
    final media = content['media'] as Map<String, dynamic>;
    await Directory('$folder/media').create(recursive: true);
    for (final entry in media.entries) {
      if (!_mediaName.hasMatch(entry.key)) continue;
      final file = File('$folder/media/${entry.key}');
      if (!await file.exists()) {
        await file.writeAsBytes(base64Decode(entry.value as String));
      }
    }
    await stage(base64Decode(content['db'] as String));
  }

  static Future<void> stage(Uint8List database) async {
    final valid = database.length > 100 &&
        utf8.decode(database.sublist(0, 15), allowMalformed: true) ==
            'SQLite format 3';
    if (!valid) throw StateError('Base de sauvegarde illisible.');
    // Version du schéma : octets 60 à 63 de l'en-tête SQLite.
    final version = ByteData.sublistView(database, 60, 64).getUint32(0);
    if (version > databaseSchemaVersion) {
      throw StateError('Sauvegarde créée par une version plus récente.');
    }
    await File('${await _folder()}/restore.sqlite')
        .writeAsBytes(database, flush: true);
  }
}
