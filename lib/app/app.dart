import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/authentication/presentation/session.dart';
import 'router/app_router.dart';
import 'theme/app_scroll_behavior.dart';
import 'theme/app_theme.dart';

/// Choix clair / sombre. Sera enregistré dans la base en phase 3.
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class SmartGymApp extends ConsumerWidget {
  const SmartGymApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'SMARTGYM+221',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      scrollBehavior: const AppScrollBehavior(),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) => InactivityLock(child: child!),
    );
  }
}
