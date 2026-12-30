import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';

final _limitProvider = StateProvider.autoDispose((ref) => 30);

final _paymentsProvider = FutureProvider.autoDispose<List<QueryRow>>((ref) {
  ref.watch(dataVersionProvider);
  return ref.watch(databaseProvider).rows(
    '''SELECT p.transaction_number, p.purpose, p.amount, p.created_at,
       m.name AS method,
       coalesce(a.first_name || ' ' || a.last_name, '') AS member
       FROM payments p
       JOIN payment_methods m ON m.id = p.method_id
       LEFT JOIN members a ON a.id = p.member_id
       ORDER BY p.created_at DESC, p.id DESC LIMIT ?''',
    [ref.watch(_limitProvider)],
  );
});

class PaymentsScreen extends ConsumerWidget {
  const PaymentsScreen({super.key});

  static const _purposes = {
    'subscription': 'Abonnement',
    'daily': 'Séance journalière',
    'duplicate_card': 'Duplicata',
    'other': 'Autre',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final limit = ref.watch(_limitProvider);
    return AsyncView<List<QueryRow>>(
      value: ref.watch(_paymentsProvider),
      builder: (rows) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (rows.isEmpty)
              const Text('Aucun paiement.', textAlign: TextAlign.center),
            for (final p in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        money(p.read<int>('amount')),
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      Text('${_purposes[p.read<String>('purpose')]} · '
                          '${p.read<String>('method')} '
                          '${p.read<String>('member')}'),
                      Text('${frDateTime(p.read<int>('created_at'))} · '
                          '${p.read<String>('transaction_number')}'),
                    ],
                  ),
                ),
              ),
            if (rows.length == limit)
              TextButton(
                onPressed: () =>
                    ref.read(_limitProvider.notifier).state += 30,
                child: const Text('Voir plus'),
              ),
          ],
        ),
      ),
    );
  }
}
