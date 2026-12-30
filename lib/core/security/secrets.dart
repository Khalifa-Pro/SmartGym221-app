import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

final _random = Random.secure();

/// Chaîne hexadécimale aléatoire et non devinable.
String randomHex(int bytes) => List.generate(
      bytes,
      (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();

/// Le PIN n'est jamais stocké : seule sa dérivation PBKDF2 l'est.
Future<String> hashPin(String pin, String salt) async {
  final algorithm = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 60000,
    bits: 256,
  );
  final key = await algorithm.deriveKey(
    secretKey: SecretKey(utf8.encode(pin)),
    nonce: utf8.encode(salt),
  );
  return base64Encode(await key.extractBytes());
}
