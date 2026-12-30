import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:local_auth/local_auth.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/backup_service.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import 'session.dart';

final hasUserProvider = FutureProvider.autoDispose<bool>((ref) {
  ref.watch(dataVersionProvider);
  return ref.watch(authRepositoryProvider).hasUser();
});

/// Première configuration, puis connexion par PIN ou empreinte.
class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _form = GlobalKey<FormState>();
  final _gym = TextEditingController();
  final _manager = TextEditingController();
  final _pin = TextEditingController();
  final _confirm = TextEditingController();
  var _busy = false;

  @override
  void dispose() {
    for (final c in [_gym, _manager, _pin, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  void _enter(int userId) {
    ref.read(sessionProvider.notifier).state = userId;
    context.go('/admin');
    // Copie locale quotidienne, sans bloquer l'ouverture.
    final backups = BackupService(ref.read(databaseProvider));
    unawaited(backups.automatic().catchError((Object _) {}));
  }

  Future<void> _submit(bool configured) async {
    if (_busy || !_form.currentState!.validate()) return;
    setState(() => _busy = true);
    final auth = ref.read(authRepositoryProvider);
    await runSafely(context, () async {
      if (configured) {
        final userId = await auth.firstUserId();
        final error = await auth.checkPin(userId, _pin.text);
        if (!mounted) return;
        error == null ? _enter(userId) : showMessage(context, error);
      } else {
        final userId = await auth.setup(
            _gym.text.trim(), _manager.text.trim(), _pin.text);
        if (mounted) _enter(userId);
      }
    });
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _biometric() async {
    await runSafely(context, () async {
      final local = LocalAuthentication();
      if (!await local.canCheckBiometrics) {
        if (mounted) showMessage(context, 'Aucune biométrie disponible.');
        return;
      }
      final ok = await local.authenticate(
        localizedReason: "Ouvrir l'administration",
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
      if (!ok || !mounted) return;
      final userId = await ref.read(authRepositoryProvider).firstUserId();
      if (mounted) _enter(userId);
    });
  }

  Widget _input(TextEditingController controller, String label,
      {bool pin = false, String? Function(String)? check}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        obscureText: pin,
        keyboardType: pin ? TextInputType.number : null,
        inputFormatters: pin
            ? [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ]
            : null,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          final text = (value ?? '').trim();
          if (text.isEmpty) return 'Obligatoire';
          return check?.call(text);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Administration')),
      body: AsyncView<bool>(
        value: ref.watch(hasUserProvider),
        builder: (configured) => AppPage(
          centered: true,
          maxWidth: 420,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                    child: FaIcon(FontAwesomeIcons.userShield, size: 44)),
                const SizedBox(height: 16),
                Text(
                  configured ? 'Saisissez votre PIN' : 'Configurer la salle',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                if (!configured) ...[
                  _input(_gym, 'Nom de la salle'),
                  _input(_manager, 'Nom du gérant'),
                ],
                _input(_pin, 'PIN (6 chiffres)',
                    pin: true,
                    check: (v) => v.length == 6 ? null : '6 chiffres requis'),
                if (!configured)
                  _input(_confirm, 'Confirmer le PIN',
                      pin: true,
                      check: (v) =>
                          v == _pin.text ? null : 'Les PIN diffèrent'),
                FilledButton(
                  onPressed: _busy ? null : () => _submit(configured),
                  child: Text(configured ? 'Se connecter' : 'Créer'),
                ),
                if (configured) ...[
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _biometric,
                    icon: const FaIcon(FontAwesomeIcons.fingerprint, size: 18),
                    label: const Text('Utiliser la biométrie'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
