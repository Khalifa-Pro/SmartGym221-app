import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/authentication/presentation/session.dart';
import '../features/licensing/presentation/license_screen.dart';
import 'router/app_router.dart';
import 'theme/app_scroll_behavior.dart';
import 'theme/app_theme.dart';

/// Choix clair / sombre.
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

/// Sans licence valide, seul l'écran d'activation existe : ni l'accueil, ni
/// l'administration, ni la base de données ne sont chargés.
class SmartGymApp extends ConsumerWidget {
  const SmartGymApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final license = ref.watch(licenseStatusProvider);
    final status = license.valueOrNull;
    if (status != null && status.state.allowsUse) {
      return MaterialApp.router(
        key: const ValueKey('application'),
        title: 'SMARTGYM+221',
        debugShowCheckedModeBanner: false,
        locale: const Locale('fr'),
        supportedLocales: const [Locale('fr')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ref.watch(themeModeProvider),
        scrollBehavior: const AppScrollBehavior(),
        routerConfig: ref.watch(routerProvider),
        builder: (context, child) => InactivityLock(child: child!),
      );
    }
    return MaterialApp(
      key: const ValueKey('activation'),
      title: 'SMARTGYM+221',
      debugShowCheckedModeBanner: false,
      locale: const Locale('fr'),
      supportedLocales: const [Locale('fr')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      scrollBehavior: const AppScrollBehavior(),
      home: Scaffold(
        body: license.hasError
            ? Center(child: Text('Erreur de licence : ${license.error}'))
            : const LicensePanel(),
      ),
    );
  }
}
