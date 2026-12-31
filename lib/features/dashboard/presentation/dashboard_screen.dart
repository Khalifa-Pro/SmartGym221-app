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
import '../../../shared/components/bar_chart.dart';
import '../../../shared/components/ui.dart';

typedef _Indicator = (String, String, IconData);
typedef _Data = ({
  List<_Indicator> indicators,
  List<String> months,
  List<int> income,
  List<int> spending,
  List<String> days,
  List<int> entries,
});

enum _Period {
  today('Aujourd’hui'),
  week('7 jours'),
  month('Ce mois'),
  year('Cette année');

  const _Period(this.label);
  final String label;

  DateTime from(DateTime now) => switch (this) {
        today => DateTime(now.year, now.month, now.day),
        week => DateTime(now.year, now.month, now.day - 6),
        month => DateTime(now.year, now.month),
        year => DateTime(now.year),
      };
}

final _periodProvider = StateProvider.autoDispose((ref) => _Period.month);

final _dashboardProvider = FutureProvider.autoDispose<_Data>((ref) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final now = DateTime.now();
  final today = isoDate(now);
  final soon = isoDate(DateTime(now.year, now.month, now.day + 7));
  final from = ref.watch(_periodProvider).from(now);
  final start = toSeconds(from);

  Future<int> count(String sql, [List<Object?> args = const []]) async =>
      (await db.rows(sql, args)).single.read<int>('n');

  final members = await count('''SELECT count(*) AS n FROM members WHERE deleted_at IS NULL''');
  final activeMembers =
      await count('''SELECT count(*) AS n FROM members WHERE is_active = 1''');
  final newMembers = await count(
      '''SELECT count(*) AS n FROM members
         WHERE registered_at >= ? AND deleted_at IS NULL''',
      [start]);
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
  const entriesSql = '''SELECT count(*) AS n FROM attendance_logs
      WHERE result = 'granted' AND scanned_at >= ? AND scanned_at < ?''';
  const incomeSql = '''SELECT coalesce(sum(CASE WHEN kind = 'payment'
      THEN amount ELSE -amount END), 0) AS n FROM payments
      WHERE created_at >= ? AND created_at < ?''';
  const spendingSql = '''SELECT coalesce(sum(amount), 0) AS n FROM expenses
      WHERE cancelled_at IS NULL AND spent_on >= ? AND spent_on < ?''';

  final tomorrow = DateTime(now.year, now.month, now.day + 1);
  final visits = await count(entriesSql, [start, toSeconds(tomorrow)]);
  final income = await count(incomeSql, [start, toSeconds(tomorrow)]);
  final spent = await count(spendingSql, [isoDate(from), isoDate(tomorrow)]);

  final months = <String>[];
  final monthIncome = <int>[];
  final monthSpending = <int>[];
  for (var back = 5; back >= 0; back--) {
    final a = DateTime(now.year, now.month - back);
    final b = DateTime(now.year, now.month - back + 1);
    months.add('${a.month.toString().padLeft(2, '0')}/${a.year % 100}');
    monthIncome.add(await count(incomeSql, [toSeconds(a), toSeconds(b)]));
    monthSpending.add(await count(spendingSql, [isoDate(a), isoDate(b)]));
  }
  final days = <String>[];
  final entries = <int>[];
  for (var back = 6; back >= 0; back--) {
    final a = DateTime(now.year, now.month, now.day - back);
    final b = DateTime(now.year, now.month, now.day - back + 1);
    days.add('${a.day}/${a.month}');
    entries.add(await count(entriesSql, [toSeconds(a), toSeconds(b)]));
  }

  return (
    indicators: <_Indicator>[
      ('Adhérents', '$members', FontAwesomeIcons.users),
      ('Adhérents actifs', '$activeMembers', FontAwesomeIcons.userCheck),
      ('Nouveaux adhérents', '$newMembers', FontAwesomeIcons.userPlus),
      ('Abonnements actifs', '$current', FontAwesomeIcons.idCard),
      (
        'Abonnements expirés',
        '$expired',
        FontAwesomeIcons.triangleExclamation
      ),
      ('À renouveler (7 j)', '$renew', FontAwesomeIcons.rotate),
      ('Présences', '$visits', FontAwesomeIcons.calendarCheck),
      ('Recettes', money(income), FontAwesomeIcons.moneyBillWave),
      ('Dépenses', money(spent), FontAwesomeIcons.receipt),
      ('Solde théorique', money(income - spent), FontAwesomeIcons.wallet),
    ],
    months: months,
    income: monthIncome,
    spending: monthSpending,
    days: days,
    entries: entries,
  );
});

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final period = ref.watch(_periodProvider);
    return AsyncView<_Data>(
      value: ref.watch(_dashboardProvider),
      builder: (data) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in _Period.values)
                  ChoiceChip(
                    label: Text(p.label),
                    selected: p == period,
                    onSelected: (_) =>
                        ref.read(_periodProvider.notifier).state = p,
                  ),
              ],
            ),
            const SizedBox(height: 16),
            ResponsiveGrid(
              children: [
                for (final (label, value, icon) in data.indicators)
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
            const SizedBox(height: 16),
            ResponsiveGrid(
              minItemWidth: 320,
              children: [
                BarChart(
                  title: 'Recettes et dépenses, 6 mois',
                  labels: data.months,
                  format: money,
                  series: [
                    (
                      name: 'Recettes',
                      color: AppColors.green,
                      values: data.income
                    ),
                    (
                      name: 'Dépenses',
                      color: Theme.of(context).colorScheme.error,
                      values: data.spending
                    ),
                  ],
                ),
                BarChart(
                  title: 'Fréquentation, 7 jours',
                  labels: data.days,
                  format: (n) => '$n passage(s)',
                  series: [
                    (
                      name: 'Présences',
                      color: AppColors.green,
                      values: data.entries
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
