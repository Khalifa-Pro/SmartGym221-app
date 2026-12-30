import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/queries.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/media.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/paged_list.dart';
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

  /// Affiche le justificatif, ou en ajoute un s'il n'y en a pas.
  Future<void> _attachment(
      BuildContext context, WidgetRef ref, int id, String? name) async {
    await runSafely(context, () async {
      if (name != null) {
        final folder = await ref.read(appFolderProvider.future);
        if (!context.mounted) return;
        await showDialog<void>(
          context: context,
          builder: (context) => Dialog(
            child: InteractiveViewer(
              child: Image.file(mediaFile(folder, name)),
            ),
          ),
        );
        return;
      }
      final picked = await pickImage(context);
      if (picked == null) return;
      await ref.read(databaseProvider).execute(
          '''UPDATE expenses SET attachment_path = ? WHERE id = ?''',
          [picked, id]);
      refreshData(ref);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PagedList(
      query: expensesQuery,
      hint: 'Libellé, observation ou date (2026-12-30)',
      header: FilledButton.icon(
        onPressed: () => _add(context, ref),
        icon: const FaIcon(FontAwesomeIcons.plus, size: 15),
        label: const Text('Ajouter une dépense'),
      ),
      itemBuilder: (e) {
        final cancelled = e.readNullable<int>('cancelled_at') != null;
        return AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            title: Text('${e.read<String>('label')} · '
                '${money(e.read<int>('amount'))}'),
            subtitle: Text('${_categories[e.read<String>('category')]} · '
                '${frDate(e.read<String>('spent_on'))}'
                '${cancelled ? ' · annulée' : ''}'),
            trailing: cancelled
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Justificatif',
                        icon: FaIcon(
                          e.readNullable<String>('attachment_path') == null
                              ? FontAwesomeIcons.paperclip
                              : FontAwesomeIcons.fileImage,
                          size: 16,
                        ),
                        onPressed: () => _attachment(
                            context,
                            ref,
                            e.read<int>('id'),
                            e.readNullable<String>('attachment_path')),
                      ),
                      IconButton(
                        tooltip: 'Annuler',
                        icon: const FaIcon(FontAwesomeIcons.ban, size: 16),
                        onPressed: () =>
                            _cancel(context, ref, e.read<int>('id')),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
