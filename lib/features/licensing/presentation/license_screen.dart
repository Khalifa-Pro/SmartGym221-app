import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/licensing/license.dart';
import '../../../core/services/device.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/brand.dart';
import '../../../shared/components/ui.dart';

typedef LicenseStatus = ({
  String device,
  String model,
  License? license,
  LicenseState state,
});

/// Hors de la base : une restauration ne touche pas à la licence.
Future<File> _file(String name) async =>
    File('${(await getApplicationDocumentsDirectory()).path}/$name');

/// Détecte une date de tablette reculée pour prolonger la licence.
Future<bool> _clockWentBack(String licenseId) async {
  final file = await _file('license.clock');
  final now = DateTime.now().millisecondsSinceEpoch;
  if (await file.exists()) {
    final parts = (await file.readAsString()).split('|');
    final last = parts.length == 2 ? int.tryParse(parts[1]) : null;
    if (parts[0] == licenseId && last != null) {
      if (now < last - const Duration(days: 2).inMilliseconds) return true;
      if (now <= last) return false;
    }
  }
  await file.writeAsString('$licenseId|$now', flush: true);
  return false;
}

Future<LicenseStatus> loadLicenseStatus() async {
  if (licensePublicKey.isEmpty && !kReleaseMode) {
    return (
      device: '',
      model: '',
      license: null,
      state: LicenseState.disabled,
    );
  }
  // Un APK de production sans clé publique reste fermé.
  final device = await deviceInfo();
  final file = await _file('license.key');
  final license = await file.exists()
      ? await readLicense(await file.readAsString(),
          publicKey: licensePublicKey)
      : null;
  var state = licenseState(license, device.code, DateTime.now());
  if (license != null &&
      state != LicenseState.missing &&
      await _clockWentBack(license.id)) {
    state = LicenseState.clockError;
  }
  return (
    device: device.code,
    model: device.model,
    license: license,
    state: state,
  );
}

final licenseStatusProvider =
    FutureProvider<LicenseStatus>((ref) => loadLicenseStatus());

typedef Reader = T Function<T>(ProviderListenable<T> provider);

/// Vérifié avant chaque encaissement, au cas où la licence expire alors que
/// l'application est restée ouverte.
Future<void> ensureLicensed(Reader read) async {
  final status = await loadLicenseStatus();
  if (!status.state.allowsUse) throw StateError(status.state.label);
}

/// Écran de l'administration : suivi et renouvellement.
class LicenseScreen extends StatelessWidget {
  const LicenseScreen({super.key});

  @override
  Widget build(BuildContext context) => const LicensePanel();
}

/// Activation : sert d'écran de verrouillage et d'écran de renouvellement.
class LicensePanel extends ConsumerStatefulWidget {
  const LicensePanel({super.key});

  @override
  ConsumerState<LicensePanel> createState() => _LicensePanelState();
}

class _LicensePanelState extends ConsumerState<LicensePanel> {
  final _key = TextEditingController();
  var _busy = false;

  @override
  void dispose() {
    _key.dispose();
    super.dispose();
  }

  Future<void> _activate(String device) async {
    setState(() => _busy = true);
    await runSafely(context, () async {
      final key = _key.text.replaceAll(RegExp(r'\s'), '');
      final license = await readLicense(key, publicKey: licensePublicKey);
      if (license == null) throw StateError('Clé invalide.');
      final state = licenseState(license, device, DateTime.now());
      if (state == LicenseState.missing) {
        throw StateError("Cette clé appartient à un autre appareil.");
      }
      if (state == LicenseState.expired) {
        throw StateError('Cette clé est déjà expirée.');
      }
      await (await _file('license.key')).writeAsString(key, flush: true);
      _key.clear();
      if (mounted) showMessage(context, 'Licence activée.');
      ref.invalidate(licenseStatusProvider);
    });
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AsyncView<LicenseStatus>(
      value: ref.watch(licenseStatusProvider),
      builder: (status) {
        if (status.state == LicenseState.disabled) {
          return AppPage(
            centered: true,
            child: Text(status.state.label, textAlign: TextAlign.center),
          );
        }
        final expires = status.license?.expires;
        final request = 'SMARTGYM+221 : demande de licence\n'
            'Code : ${status.device}\nAppareil : ${status.model}';
        return AppPage(
          centered: true,
          maxWidth: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(child: AppLogo(size: 80)),
              const SizedBox(height: 16),
              Text(status.state.label,
                  style: text.titleLarge, textAlign: TextAlign.center),
              if (expires != null)
                Text('Échéance : ${frDate(isoDate(expires))}',
                    textAlign: TextAlign.center),
              const SizedBox(height: 20),
              const Text('Code de cet appareil',
                  textAlign: TextAlign.center),
              SelectableText(status.device,
                  style: text.headlineSmall, textAlign: TextAlign.center),
              Text(status.model, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => Share.share(request),
                icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 18),
                label: const Text('Envoyer mon code au vendeur'),
              ),
              TextButton(
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: status.device));
                  if (context.mounted) showMessage(context, 'Code copié.');
                },
                child: const Text('Copier le code'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _key,
                minLines: 2,
                maxLines: 5,
                onChanged: (_) => userActivity.value++,
                decoration: const InputDecoration(
                  labelText: 'Collez ici la clé de licence reçue',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _busy ? null : () => _activate(status.device),
                child: const Text('Activer'),
              ),
            ],
          ),
        );
      },
    );
  }
}
