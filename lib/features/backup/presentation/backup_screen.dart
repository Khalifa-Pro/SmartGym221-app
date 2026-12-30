import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/backup_service.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

final _copiesProvider = FutureProvider.autoDispose<List<File>>((ref) {
  ref.watch(dataVersionProvider);
  return BackupService.localCopies();
});

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  var _busy = false;

  BackupService get _service => BackupService(ref.read(databaseProvider));

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    await runSafely(context, action);
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _export() async {
    final values = await showFormDialog(
      context,
      title: 'Mot de passe de la sauvegarde',
      confirm: 'Créer',
      fields: const [
        Field('password', 'Mot de passe (8 caractères)', secret: true),
        Field('again', 'Confirmer', secret: true),
      ],
    );
    if (values == null || !mounted) return;
    await _run(() async {
      final password = values['password']!;
      if (password.length < 8 || password != values['again']) {
        throw StateError('8 caractères minimum, saisis deux fois.');
      }
      final file = await _service.exportEncrypted(password);
      refreshData(ref);
      await Share.shareXFiles([XFile(file.path)]);
    });
  }

  /// Après préparation, l'application se ferme : la base est remplacée au
  /// démarrage suivant.
  Future<void> _restart() async {
    await ref.read(databaseProvider).audit(
        ref.read(sessionProvider), 'Restauration demandée');
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Restauration prête'),
        content: const Text(
            "L'application va se fermer. Rouvrez-la pour terminer."),
        actions: [
          FilledButton(
            onPressed: () => exit(0),
            child: const Text("Fermer l'application"),
          ),
        ],
      ),
    );
  }

  Future<bool> _authorize() async {
    if (!await confirmAction(context,
            'Remplacer toutes les données actuelles par la sauvegarde ?') ||
        !mounted) {
      return false;
    }
    return confirmPin(context, ref);
  }

  Future<void> _import() async {
    if (!await _authorize() || !mounted) return;
    final picked = await openFile();
    if (picked == null || !mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Mot de passe de la sauvegarde',
      confirm: 'Restaurer',
      fields: const [Field('password', 'Mot de passe', secret: true)],
    );
    if (values == null || !mounted) return;
    await _run(() async {
      await _service.prepareImport(
          await picked.readAsBytes(), values['password']!);
      await _restart();
    });
  }

  Future<void> _restoreLocal(File file) async {
    if (!await _authorize() || !mounted) return;
    await _run(() async {
      await BackupService.stage(await file.readAsBytes());
      await _restart();
    });
  }

  @override
  Widget build(BuildContext context) {
    final copies = ref.watch(_copiesProvider).valueOrNull ?? const <File>[];
    return AppPage(
      maxWidth: 640,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Envoyez régulièrement une sauvegarde hors de la tablette '
              '(Drive, e-mail). Sans le mot de passe, elle est irrécupérable.'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _busy ? null : _export,
            icon: const FaIcon(FontAwesomeIcons.fileExport, size: 16),
            label: const Text('Créer et envoyer une sauvegarde'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _busy ? null : _import,
            icon: const FaIcon(FontAwesomeIcons.fileImport, size: 16),
            label: const Text('Restaurer depuis un fichier'),
          ),
          if (_busy) const LinearProgressIndicator(),
          const SizedBox(height: 24),
          Text('Copies automatiques sur la tablette',
              style: Theme.of(context).textTheme.titleLarge),
          if (copies.isEmpty) const Text('Aucune pour le moment.'),
          for (final file in copies)
            ListTile(
              title: Text(file.uri.pathSegments.last),
              trailing: IconButton(
                tooltip: 'Restaurer',
                icon: const FaIcon(FontAwesomeIcons.clockRotateLeft, size: 16),
                onPressed: _busy ? null : () => _restoreLocal(file),
              ),
            ),
        ],
      ),
    );
  }
}
