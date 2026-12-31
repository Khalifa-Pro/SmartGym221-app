import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../shared/components/logos.dart';
import '../../../shared/components/ui.dart';
import '../data/billing_repository.dart';

final billingProvider =
    Provider((ref) => BillingRepository(ref.watch(databaseProvider)));

/// Liste déroulante des moyens de paiement actifs, avec leur logo.
Future<Field> methodField(WidgetRef ref, String key, String label) async {
  final rows = await ref.read(databaseProvider).rows(
        '''SELECT id, name, logo_path FROM payment_methods
           WHERE is_active = 1 ORDER BY id''',
      );
  return Field(
    key,
    label,
    options: {
      for (final r in rows) '${r.read<int>('id')}': r.read<String>('name'),
    },
    icons: {
      for (final r in rows)
        '${r.read<int>('id')}': MethodLogo(
          name: r.read<String>('name'),
          logo: r.readNullable<String>('logo_path'),
          size: 24,
        ),
    },
  );
}
