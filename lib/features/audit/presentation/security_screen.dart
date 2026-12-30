import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

final _auditProvider = FutureProvider.autoDispose<List<QueryRow>>((ref) {
  ref.watch(dataVersionProvider);
  return ref.watch(databaseProvider).rows(
    '''SELECT action_name, old_value, new_value, created_at FROM audit_logs
       ORDER BY id DESC LIMIT 100''',
  );
});

/// PIN et journal d'audit (lecture seule).
class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  Future<void> _changePin(BuildContext context, WidgetRef ref) async {
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Nouveau PIN (6 chiffres)',
      fields: const [
        Field('pin', 'Nouveau PIN', number: true, secret: true),
        Field('again', 'Confirmer', number: true, secret: true),
      ],
    );
    if (values == null || !context.mounted) return;
    final pin = values['pin']!;
    if (pin.length != 6 || pin != values['again']) {
      showMessage(context, 'Saisissez deux fois le même PIN de 6 chiffres.');
      return;
    }
    final ok = await runSafely(
      context,
      () => ref
          .read(authRepositoryProvider)
          .changePin(ref.read(sessionProvider)!, pin),
    );
    if (!ok || !context.mounted) return;
    refreshData(ref);
    showMessage(context, 'PIN modifié.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView<List<QueryRow>>(
      value: ref.watch(_auditProvider),
      builder: (rows) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: () => _changePin(context, ref),
              icon: const FaIcon(FontAwesomeIcons.lock, size: 16),
              label: const Text('Changer le PIN'),
            ),
            const SizedBox(height: 24),
            Text('Journal des opérations',
                style: Theme.of(context).textTheme.titleLarge),
            if (rows.isEmpty) const Text('Aucune opération.'),
            for (final a in rows)
              ListTile(
                title: Text(a.read<String>('action_name')),
                subtitle: Text([
                  frDateTime(a.read<int>('created_at')),
                  if (a.readNullable<String>('old_value') case final old?)
                    'Avant : $old',
                  if (a.readNullable<String>('new_value') case final value?)
                    'Après : $value',
                ].join('\n')),
              ),
          ],
        ),
      ),
    );
  }
}
