import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/services.dart';

const _channel = MethodChannel('smartgym/device');

/// Code propre à l'appareil, dérivé de l'identifiant Android. Il reste le même
/// après réinstallation, mais change après une réinitialisation d'usine ou si
/// la clé de signature de l'APK change.
Future<({String code, String model})> deviceInfo() async {
  final info = await _channel.invokeMapMethod<String, String>('info');
  final id = info?['id'];
  if (id == null || id.isEmpty) {
    throw StateError("Identifiant de l'appareil indisponible.");
  }
  final hash = await Sha256().hash(utf8.encode('smartgym:$id'));
  final code = hash.bytes
      .take(8)
      .map((b) => b.toRadixString(16).padLeft(2, '0'))
      .join()
      .toUpperCase();
  return (code: code, model: info?['model'] ?? '');
}

Future<String> deviceId() async => (await deviceInfo()).code;
