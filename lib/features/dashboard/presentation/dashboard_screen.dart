import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../core/widgets/responsive_grid.dart';
import '../../../shared/components/ui.dart';

typedef _Indicator = (String, String, IconData);

final _dashboardProvider =
    FutureProvider.autoDispose<List<_Indicator>>((ref) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final now = DateTime.now();
  final today = isoDate(now);
  final soon = isoDate(DateTime(now.year, now.month, now.day + 7));
  final dayStart = toSeconds(DateTime(now.year, now.month, now.day));
  final monthStart = toSeconds(DateTime(now.year, now.month));
  final monthDate = isoDate(DateTime(now.year, now.month));

  Future<int> count(String sql, [List<Object?> args = const []]) async =>
      (await db.rows(sql, args)).single.read<int>('n');

  final members = await count('''SELECT count(*) AS n FROM members''');
  final activeMembers =
      await count('''SELECT count(*) AS n FROM members WHERE is_active = 1''');
  final newMembers = await count(
      '''SELECT count(*) AS n FROM members WHERE registered_at >= ?''',
      [monthStart]);
  final current = await count(
      '''SELECT count(DISTINCT member_id) AS n FROM subscriptions
         WHERE status = 'active' AND start_date <= ? AND end_date >= ?''',
      [today, today]);
  final expired = await count(
      '''SELECT count(*) AS n FROM (SELECT member_id FROM subscriptions
         WHERE status = 'active' GROUP BY member_id
         HAVING max(end_date) < ?)''',
      [today]);
  final renew = await count(
      '''SELECT count(*) AS n FROM (SELECT member_id FROM subscriptions
         WHERE status = 'active' GROUP BY member_id
         HAVING max(end_date) BETWEEN ? AND ?)''',
      [today, soon]);
  final visits = await count(
      '''SELECT count(*) AS n FROM attendance_logs
         WHERE result = 'granted' AND scanned_at >= ?''',
      [dayStart]);

  const income = '''SELECT coalesce(sum(CASE WHEN kind = 'payment'
      THEN amount ELSE -amount END), 0) AS n FROM payments
      WHERE created_at >= ?''';
  final dayIncome = await count(income, [dayStart]);
  final monthIncome = await count(income, [monthStart]);
  final monthExpenses = await count(
      '''SELECT coalesce(sum(amount), 0) AS n FROM expenses
         WHERE cancelled_at IS NULL AND spent_on >= ?''',
      [monthDate]);

  return [
    ('Adhérents', '$members', FontAwesomeIcons.users),
    ('Adhérents actifs', '$activeMembers', FontAwesomeIcons.userCheck),
    ('Nouveaux ce mois', '$newMembers', FontAwesomeIcons.userPlus),
    ('Abonnements actifs', '$current', FontAwesomeIcons.idCard),
    ('Abonnements expirés', '$expired', FontAwesomeIcons.triangleExclamation),
    ('À renouveler (7 j)', '$renew', FontAwesomeIcons.rotate),
    ("Présences aujourd'hui", '$visits', FontAwesomeIcons.calendarCheck),
    ('Recettes du jour', money(dayIncome), FontAwesomeIcons.moneyBillWave),
    ('Recettes du mois', money(monthIncome), FontAwesomeIcons.chartLine),
    ('Dépenses du mois', money(monthExpenses), FontAwesomeIcons.receipt),
    ('Solde du mois', money(monthIncome - monthExpenses),
        FontAwesomeIcons.wallet),
  ];
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return AsyncView<List<_Indicator>>(
      value: ref.watch(_dashboardProvider),
      builder: (indicators) => AppPage(
        child: ResponsiveGrid(
          children: [
            for (final (label, value, icon) in indicators)
              AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.green.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: FaIcon(icon, size: 20),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: text.bodyMedium),
                          const SizedBox(height: 4),
                          Text(
                            value,
                            style: text.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
