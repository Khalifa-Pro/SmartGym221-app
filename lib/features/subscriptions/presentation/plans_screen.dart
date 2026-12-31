import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/paged_list.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

final _offersProvider = FutureProvider.autoDispose<
    ({List<QueryRow> plans, List<QueryRow> rates})>((ref) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  return (
    plans: await db.rows('''SELECT id, name, duration_value, duration_unit,
        price, is_active, description FROM subscription_plans ORDER BY price'''),
    rates: await db.rows('''SELECT id, name, price, is_active
        FROM daily_rates ORDER BY price'''),
  );
});

/// Formules d'abonnement et tarifs de séance. Toute modification de tarif
/// demande le PIN et est journalisée.
class PlansScreen extends ConsumerWidget {
  const PlansScreen({super.key});

  Future<void> _editPlan(
      BuildContext context, WidgetRef ref, QueryRow? plan) async {
    if (!await confirmPin(context, ref, grace: true) || !context.mounted) return;
    final values = await showFormDialog(
      context,
      title: plan == null ? 'Nouvelle formule' : 'Modifier la formule',
      fields: [
        Field('name', 'Nom', initial: plan?.read<String>('name') ?? ''),
        Field('value', 'Durée',
            number: true,
            initial: '${plan?.read<int>('duration_value') ?? 1}'),
        Field('unit', 'Unité',
            initial: plan?.read<String>('duration_unit') ?? 'month',
            options: const {'month': 'Mois', 'day': 'Jours'}),
        Field('price', 'Prix (FCFA)',
            number: true, initial: '${plan?.read<int>('price') ?? ''}'),
        Field('description', 'Description (facultative)',
            required: false,
            initial: plan?.readNullable<String>('description') ?? ''),
        Field('active', 'Statut',
            initial: '${plan?.read<int>('is_active') ?? 1}',
            options: const {'1': 'Active', '0': 'Inactive'}),
        if (plan != null) const Field('reason', 'Motif'),
      ],
    );
    if (values == null || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final args = <Object?>[
      values['name'],
      int.parse(values['value']!),
      values['unit'],
      int.parse(values['price']!),
      int.parse(values['active']!),
      values['description'],
    ];
    final ok = await runSafely(context, () async {
      if (plan == null) {
        await db.insert(
          '''INSERT INTO subscription_plans
             (name, duration_value, duration_unit, price, is_active,
             description) VALUES (?, ?, ?, ?, ?, ?)''',
          args,
        );
      } else {
        await db.execute(
          '''UPDATE subscription_plans SET name = ?, duration_value = ?,
             duration_unit = ?, price = ?, is_active = ?, description = ?
             WHERE id = ?''',
          [...args, plan.read<int>('id')],
        );
      }
      await db.audit(ref.read(sessionProvider), 'Formule enregistrée',
          oldValue: plan == null ? null : money(plan.read<int>('price')),
          newValue: '${values['name']} : ${money(int.parse(values['price']!))}',
          reason: values['reason']);
    });
    if (ok) refreshData(ref);
  }

  Future<void> _editRate(
      BuildContext context, WidgetRef ref, QueryRow? rate) async {
    if (!await confirmPin(context, ref, grace: true) || !context.mounted) return;
    final values = await showFormDialog(
      context,
      title: rate == null ? 'Nouveau tarif séance' : 'Modifier le tarif',
      fields: [
        Field('name', 'Nom', initial: rate?.read<String>('name') ?? 'Séance'),
        Field('price', 'Prix (FCFA)',
            number: true, initial: '${rate?.read<int>('price') ?? ''}'),
        Field('active', 'Statut',
            initial: '${rate?.read<int>('is_active') ?? 1}',
            options: const {'1': 'Actif', '0': 'Inactif'}),
        if (rate != null) const Field('reason', 'Motif'),
      ],
    );
    if (values == null || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final args = <Object?>[
      values['name'],
      int.parse(values['price']!),
      int.parse(values['active']!),
    ];
    final ok = await runSafely(context, () async {
      if (rate == null) {
        await db.insert(
          '''INSERT INTO daily_rates (name, price, is_active)
             VALUES (?, ?, ?)''',
          args,
        );
      } else {
        await db.execute(
          '''UPDATE daily_rates SET name = ?, price = ?, is_active = ?
             WHERE id = ?''',
          [...args, rate.read<int>('id')],
        );
      }
      await db.audit(ref.read(sessionProvider), 'Tarif séance enregistré',
          oldValue: rate == null ? null : money(rate.read<int>('price')),
          newValue: '${values['name']} : ${money(int.parse(values['price']!))}',
          reason: values['reason']);
    });
    if (ok) refreshData(ref);
  }

  Widget _tile(String title, String subtitle, bool active, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          title: Text(title),
          subtitle: Text(active ? subtitle : '$subtitle (inactif)'),
          trailing: const FaIcon(FontAwesomeIcons.pen, size: 15),
          onTap: onTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = Theme.of(context).textTheme.titleLarge;
    return AsyncView(
      value: ref.watch(_offersProvider),
      builder: (data) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Formules d'abonnement", style: title),
            const SizedBox(height: 12),
            PagedColumn<QueryRow>(
              items: data.plans,
              itemBuilder: (p) => _tile(
                p.read<String>('name'),
                '${p.read<int>('duration_value')} '
                    '${p.read<String>('duration_unit') == 'day' ? 'jour(s)' : 'mois'}'
                    ' · ${money(p.read<int>('price'))}',
                p.read<int>('is_active') == 1,
                () => _editPlan(context, ref, p),
              ),
            ),
            FilledButton.icon(
              onPressed: () => _editPlan(context, ref, null),
              icon: const FaIcon(FontAwesomeIcons.plus, size: 15),
              label: const Text('Ajouter une formule'),
            ),
            const SizedBox(height: 32),
            Text('Tarifs de séance journalière', style: title),
            const SizedBox(height: 12),
            PagedColumn<QueryRow>(
              items: data.rates,
              itemBuilder: (r) => _tile(
                r.read<String>('name'),
                money(r.read<int>('price')),
                r.read<int>('is_active') == 1,
                () => _editRate(context, ref, r),
              ),
            ),
            FilledButton.icon(
              onPressed: () => _editRate(context, ref, null),
              icon: const FaIcon(FontAwesomeIcons.plus, size: 15),
              label: const Text('Ajouter un tarif'),
            ),
          ],
        ),
      ),
    );
  }
}
