import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/audit/presentation/security_screen.dart';
import '../../features/authentication/presentation/auth_screen.dart';
import '../../features/backup/presentation/backup_screen.dart';
import '../../features/cash_register/presentation/cash_screen.dart';
import '../../features/licensing/presentation/license_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/authentication/presentation/session.dart';
import '../../features/daily_visits/presentation/daily_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/expenses/presentation/expenses_screen.dart';
import '../../features/expiries/presentation/expiries_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/members/presentation/member_detail_screen.dart';
import '../../features/members/presentation/members_screen.dart';
import '../../features/payments/presentation/payments_screen.dart';
import '../../features/qr_scanner/presentation/scanner_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/subscriptions/presentation/plans_screen.dart';
import '../../shared/components/admin_shell.dart';
import 'destinations.dart';

Widget _adminPage(AdminDestination destination) => switch (destination.path) {
      '/admin' => const DashboardScreen(),
      '/admin/adherents' => const MembersScreen(),
      '/admin/abonnements' => const PlansScreen(),
      '/admin/paiements' => const PaymentsScreen(),
      '/admin/depenses' => const ExpensesScreen(),
      '/admin/parametres' => const SettingsScreen(),
      '/admin/securite' => const SecurityScreen(),
      '/admin/echeances' => const ExpiriesScreen(),
      '/admin/caisse' => const CashScreen(),
      '/admin/rapports' => const ReportsScreen(),
      '/admin/sauvegardes' => const BackupScreen(),
      _ => const LicenseScreen(),
    };

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier(0);
  ref.listen(sessionProvider, (_, __) => refresh.value++);
  final router = GoRouter(
    navigatorKey: ref.watch(rootNavigatorKeyProvider),
    refreshListenable: refresh,
    redirect: (context, state) {
      final isAdmin = state.matchedLocation.startsWith('/admin');
      return isAdmin && ref.read(sessionProvider) == null ? '/connexion' : null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: 'scanner',
            builder: (context, state) => const ScannerScreen(),
          ),
          GoRoute(
            path: 'journalier',
            builder: (context, state) => const DailyScreen(),
          ),
          GoRoute(
            path: 'connexion',
            builder: (context, state) => const AuthScreen(),
          ),
        ],
      ),
      ShellRoute(
        builder: (context, state, child) =>
            AdminShell(location: state.matchedLocation, child: child),
        routes: [
          for (final destination in adminDestinations)
            GoRoute(
              path: destination.path,
              pageBuilder: (context, state) =>
                  NoTransitionPage(child: _adminPage(destination)),
            ),
          GoRoute(
            path: '/admin/adherents/:id',
            pageBuilder: (context, state) => NoTransitionPage(
              child: MemberDetailScreen(
                memberId: int.parse(state.pathParameters['id']!),
              ),
            ),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
