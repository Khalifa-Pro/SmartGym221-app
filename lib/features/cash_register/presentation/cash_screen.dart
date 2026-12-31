import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/queries.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/logos.dart';
import '../../../shared/components/paged_list.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

typedef _Cash = ({
  int? sessionId,
  List<QueryRow> methods,
  int income,
  int expenses,
  int theoretical,
  int count,
});

final _cashProvider = FutureProvider.autoDispose<_Cash>((ref) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final open = await db.rows(
      '''SELECT id, opening_float FROM cash_sessions WHERE is_open = 1''');
  if (open.isEmpty) {
    return (
      sessionId: null,
      methods: <QueryRow>[],
      income: 0,
      expenses: 0,
      theoretical: 0,
      count: 0,
    );
  }
  final id = open.single.read<int>('id');
  final methods = await db.rows(
    '''SELECT m.name, m.logo_path, m.is_cash, count(*) AS n,
       sum(CASE WHEN p.kind = 'payment' THEN p.amount ELSE -p.amount END)
         AS total
       FROM cash_transactions t JOIN payments p ON p.id = t.payment_id
       JOIN payment_methods m ON m.id = p.method_id
       WHERE t.session_id = ? GROUP BY m.id''',
    [id],
  );
  final spent = (await db.rows(
    '''SELECT coalesce(sum(e.amount), 0) AS total,
       coalesce(sum(CASE WHEN m.is_cash THEN e.amount ELSE 0 END), 0) AS cash
       FROM cash_transactions t JOIN expenses e ON e.id = t.expense_id
       JOIN payment_methods m ON m.id = e.method_id
       WHERE t.session_id = ? AND e.cancelled_at IS NULL''',
    [id],
  ))
      .single;
  var income = 0;
  var cash = 0;
  var count = 0;
  for (final m in methods) {
    income += m.read<int>('total');
    count += m.read<int>('n');
    if (m.read<int>('is_cash') == 1) cash += m.read<int>('total');
  }
  return (
    sessionId: id,
    methods: methods,
    income: income,
    expenses: spent.read<int>('total'),
    theoretical:
        open.single.read<int>('opening_float') + cash - spent.read<int>('cash'),
    count: count,
  );
});

class CashScreen extends ConsumerWidget {
  const CashScreen({super.key});

  Future<void> _close(BuildContext context, WidgetRef ref, _Cash cash) async {
    final values = await showFormDialog(
      context,
      title: 'Clôturer la caisse',
      confirm: 'Continuer',
      fields: const [
        Field('float', 'Fond de caisse au départ (FCFA)',
            number: true, initial: '0'),
        Field('counted', 'Espèces comptées (FCFA)', number: true),
      ],
    );
    if (values == null || !context.mounted) return;
    final theoretical = cash.theoretical + int.parse(values['float']!);
    final counted = int.parse(values['counted']!);
    final gap = counted - theoretical;
    String? reason;
    if (gap != 0) {
      reason = await askReason(context, 'Écart de ${money(gap)} : motif');
      if (reason == null) return;
    } else if (!await confirmAction(context, 'Clôturer la caisse ?')) {
      return;
    }
    if (!context.mounted) return;
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      final userId = ref.read(sessionProvider)!;
      await db.execute(
        '''UPDATE cash_sessions SET is_open = 0, closed_at = ?, closed_by = ?,
           opening_float = ?, theoretical_cash = ?, counted_cash = ?
           WHERE id = ? AND is_open = 1''',
        [
          nowSeconds(),
          userId,
          int.parse(values['float']!),
          theoretical,
          counted,
          cash.sessionId,
        ],
      );
      await db.audit(userId, 'Clôture de caisse',
          newValue: 'Théorique ${money(theoretical)}, écart ${money(gap)}',
          reason: reason);
    });
    if (ok) refreshData(ref);
  }

  Future<void> _reopen(BuildContext context, WidgetRef ref, int id) async {
    final reason = await askReason(context, 'Rouvrir cette caisse');
    if (reason == null || !context.mounted) return;
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      // Refusé par la base si une autre caisse est déjà ouverte.
      await db.execute(
        '''UPDATE cash_sessions SET is_open = 1, closed_at = NULL,
           closed_by = NULL, opening_float = 0 WHERE id = ?''',
        [id],
      );
      await db.audit(ref.read(sessionProvider), 'Réouverture de caisse',
          newValue: 'Caisse $id', reason: reason);
    });
    if (ok) refreshData(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return PagedList(
      query: closuresQuery,
      hint: 'Rechercher une clôture (gérant ou date)',
      header: AsyncView<_Cash>(
        value: ref.watch(_cashProvider),
        builder: (cash) => AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (cash.sessionId == null)
                const Text('Aucune caisse ouverte. Elle s’ouvre au prochain '
                    'encaissement.')
              else ...[
                Text('Caisse en cours', style: text.titleLarge),
                Text('Encaissements : ${money(cash.income)}'),
                Text('Dépenses : ${money(cash.expenses)}'),
                for (final m in cash.methods)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        MethodLogo(
                          name: m.read<String>('name'),
                          logo: m.readNullable<String>('logo_path'),
                          size: 28,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('${m.read<String>('name')} : '
                              '${money(m.read<int>('total'))}'),
                        ),
                      ],
                    ),
                  ),
                Text('Transactions : ${cash.count}'),
                Text('Espèces théoriques (hors fond) : '
                    '${money(cash.theoretical)}'),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => _close(context, ref, cash),
                  icon: const FaIcon(FontAwesomeIcons.lock, size: 15),
                  label: const Text('Clôturer la caisse'),
                ),
              ],
            ],
          ),
        ),
      ),
      itemBuilder: (s) {
        final theoretical = s.read<int>('theoretical_cash');
        final counted = s.read<int>('counted_cash');
        return AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            title: Text(frDateTime(s.read<int>('closed_at'))),
            subtitle: Text('${s.read<String>('full_name')} · compté '
                '${money(counted)} · écart ${money(counted - theoretical)}'),
            trailing: IconButton(
              tooltip: 'Rouvrir',
              icon: const FaIcon(FontAwesomeIcons.lockOpen, size: 15),
              onPressed: () => _reopen(context, ref, s.read<int>('id')),
            ),
          ),
        );
      },
    );
  }
}
