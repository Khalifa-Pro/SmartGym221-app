import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import '../../subscriptions/presentation/billing.dart';

const _categories = {
  'electricity': 'Électricité',
  'water': 'Eau',
  'maintenance': 'Entretien',
  'equipment': 'Matériel',
  'cleaning': 'Nettoyage',
  'other': 'Autres dépenses',
};

final _expensesProvider = FutureProvider.autoDispose<List<QueryRow>>((ref) {
  ref.watch(dataVersionProvider);
  return ref.watch(databaseProvider).rows(
    '''SELECT id, label, amount, category, spent_on FROM expenses
       WHERE cancelled_at IS NULL ORDER BY spent_on DESC, id DESC LIMIT 100''',
  );
});

class ExpensesScreen extends ConsumerWidget {
  const ExpensesScreen({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final methods = await paymentMethods(ref);
    if (!context.mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Nouvelle dépense',
      fields: [
        const Field('label', 'Libellé'),
        const Field('amount', 'Montant (FCFA)', number: true),
        const Field('category', 'Catégorie', options: _categories),
        Field('method', 'Payée par', options: methods),
        const Field('note', 'Observation', required: false),
      ],
    );
    if (values == null || !context.mounted) return;
    final ok = await runSafely(context, () async {
      await ref.read(databaseProvider).insert(
        '''INSERT INTO expenses
           (label, amount, category, method_id, spent_on, note)
           VALUES (?, ?, ?, ?, ?, ?)''',
        [
          values['label'],
          int.parse(values['amount']!),
          values['category'],
          int.parse(values['method']!),
          isoDate(DateTime.now()),
          values['note'],
        ],
      );
    });
    if (ok) refreshData(ref);
  }

  /// Une dépense n'est jamais effacée : elle est annulée avec un motif.
  Future<void> _cancel(BuildContext context, WidgetRef ref, int id) async {
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Annuler la dépense',
      confirm: 'Annuler la dépense',
      fields: const [Field('reason', 'Motif')],
    );
    if (values == null || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      await db.execute(
        '''UPDATE expenses SET cancelled_at = ?, cancel_reason = ?
           WHERE id = ?''',
        [nowSeconds(), values['reason'], id],
      );
      await db.audit(ref.read(sessionProvider), 'Dépense annulée',
          newValue: 'Dépense $id : ${values['reason']}');
    });
    if (ok) refreshData(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView<List<QueryRow>>(
      value: ref.watch(_expensesProvider),
      builder: (rows) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: () => _add(context, ref),
              icon: const FaIcon(FontAwesomeIcons.plus, size: 15),
              label: const Text('Ajouter une dépense'),
            ),
            const SizedBox(height: 16),
            if (rows.isEmpty)
              const Text('Aucune dépense.', textAlign: TextAlign.center),
            for (final e in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    title: Text('${e.read<String>('label')} · '
                        '${money(e.read<int>('amount'))}'),
                    subtitle: Text(
                        '${_categories[e.read<String>('category')]} · '
                        '${frDate(e.read<String>('spent_on'))}'),
                    trailing: IconButton(
                      tooltip: 'Annuler',
                      icon: const FaIcon(FontAwesomeIcons.ban, size: 16),
                      onPressed: () => _cancel(context, ref, e.read<int>('id')),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
