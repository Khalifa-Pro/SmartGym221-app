import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../shared/components/ui.dart';
import '../data/auth_repository.dart';

/// Identifiant du gérant connecté, `null` en mode accueil.
final sessionProvider = StateProvider<int?>((ref) => null);

final rootNavigatorKeyProvider =
    Provider((ref) => GlobalKey<NavigatorState>());

final authRepositoryProvider =
    Provider((ref) => AuthRepository(ref.watch(databaseProvider)));

/// Réauthentification avant une opération sensible.
Future<bool> confirmPin(BuildContext context, WidgetRef ref) async {
  final userId = ref.read(sessionProvider);
  if (userId == null) return false;
  final values = await showFormDialog(
    context,
    title: 'Confirmez votre PIN',
    confirm: 'Valider',
    fields: const [Field('pin', 'PIN', number: true, secret: true)],
  );
  if (values == null) return false;
  final error =
      await ref.read(authRepositoryProvider).checkPin(userId, values['pin']!);
  if (error != null && context.mounted) showMessage(context, error);
  return error == null;
}

/// Verrouille l'administration après une période sans interaction.
class InactivityLock extends ConsumerStatefulWidget {
  const InactivityLock({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<InactivityLock> createState() => _InactivityLockState();
}

class _InactivityLockState extends ConsumerState<InactivityLock> {
  Timer? _timer;
  late final AppLifecycleListener _lifecycle;
  var _delay = const Duration(seconds: 120);
  var _lastActivity = DateTime.now();

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () {
      if (DateTime.now().difference(_lastActivity) >= _delay) _lock();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _touch() {
    _timer?.cancel();
    if (ref.read(sessionProvider) == null) return;
    _lastActivity = DateTime.now();
    _timer = Timer(_delay, _lock);
  }

  Future<void> _start() async {
    _touch();
    final settings = await ref.read(databaseProvider).rows(
          '''SELECT lock_after_seconds FROM gym_settings WHERE id = 1''',
        );
    if (!mounted || settings.isEmpty) return;
    _delay = Duration(seconds: settings.first.read<int>('lock_after_seconds'));
    _touch();
  }

  void _lock() {
    if (!mounted || ref.read(sessionProvider) == null) return;
    _timer?.cancel();
    // Ferme les dialogues et les pages ouvertes par-dessus l'administration.
    ref
        .read(rootNavigatorKeyProvider)
        .currentState
        ?.popUntil((route) => route.isFirst);
    ref.read(sessionProvider.notifier).state = null;
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(sessionProvider, (_, next) {
      next == null ? _timer?.cancel() : _start();
    });
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _touch(),
      onPointerMove: (_) => _touch(),
      child: widget.child,
    );
  }
}
