import 'dart:convert';

import 'package:cryptography/cryptography.dart';

/// COLLEZ ICI, entre les guillemets de defaultValue, la clé publique affichée
/// par `python licence.py init`. La clé privée ne va jamais dans l'application.
const licensePublicKey =
    String.fromEnvironment('LICENSE_PUBLIC_KEY', defaultValue: 't--Wk07P1HSvcPYY34bI3hd-FN_PKkuUn8hgywi8NBU');

const gracePeriod = Duration(days: 15);

typedef License = ({String id, String device, String type, DateTime? expires});

enum LicenseState {
  disabled('Contrôle de licence non activé (développement)'),
  missing('Aucune licence active'),
  valid('Licence valide'),
  grace('Licence expirée : renouvelez-la sous 15 jours'),
  expired('Licence expirée'),
  clockError('La date de la tablette est incorrecte');

  const LicenseState(this.label);
  final String label;

  bool get allowsUse => this == disabled || this == valid || this == grace;
}

/// Vérifie la signature Ed25519 ; renvoie `null` si la clé est invalide.
Future<License?> readLicense(String key, {required String publicKey}) async {
  try {
    final parts = key.trim().split('.');
    final payload = base64Url.decode(base64Url.normalize(parts[0]));
    final signature = base64Url.decode(base64Url.normalize(parts[1]));
    final ok = await Ed25519().verify(
      payload,
      signature: Signature(
        signature,
        publicKey: SimplePublicKey(
          base64Url.decode(base64Url.normalize(publicKey)),
          type: KeyPairType.ed25519,
        ),
      ),
    );
    if (!ok) return null;
    final data = jsonDecode(utf8.decode(payload)) as Map<String, dynamic>;
    final expires = data['expires'] as String?;
    return (
      id: data['id'] as String,
      device: data['device'] as String,
      type: data['type'] as String,
      expires: expires == null ? null : DateTime.parse(expires),
    );
  } catch (_) {
    return null;
  }
}

LicenseState licenseState(License? license, String device, DateTime now) {
  if (license == null || license.device != device) return LicenseState.missing;
  final expires = license.expires;
  if (expires == null) return LicenseState.valid;
  final end = expires.add(const Duration(days: 1));
  if (now.isBefore(end)) return LicenseState.valid;
  return now.isBefore(end.add(gracePeriod))
      ? LicenseState.grace
      : LicenseState.expired;
}
