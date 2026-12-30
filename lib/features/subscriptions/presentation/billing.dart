import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../data/billing_repository.dart';

final billingProvider =
    Provider((ref) => BillingRepository(ref.watch(databaseProvider)));

/// Moyens de paiement actifs, pour les listes déroulantes.
Future<Map<String, String>> paymentMethods(WidgetRef ref) async {
  final rows = await ref.read(databaseProvider).rows(
        '''SELECT id, name FROM payment_methods WHERE is_active = 1
           ORDER BY id''',
      );
  return {for (final r in rows) '${r.read<int>('id')}': r.read<String>('name')};
}
