import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _editGym(BuildContext context, WidgetRef ref) async {
    if (!await confirmPin(context, ref)) return;
    final db = ref.read(databaseProvider);
    final current = (await db.rows('''SELECT gym_name, phone,
        duplicate_card_fee, lock_after_seconds FROM gym_settings
        WHERE id = 1'''))
        .single;
    if (!context.mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Établissement',
      fields: [
        Field('name', 'Nom de la salle',
            initial: current.read<String>('gym_name')),
        Field('phone', 'Téléphone',
            required: false,
            initial: current.readNullable<String>('phone') ?? ''),
        Field('fee', 'Frais de duplicata (FCFA)',
            number: true,
            initial: '${current.read<int>('duplicate_card_fee')}'),
        Field('lock', 'Verrouillage après (secondes)',
            number: true,
            initial: '${current.read<int>('lock_after_seconds')}'),
      ],
    );
    if (values == null || !context.mounted) return;
    final ok = await runSafely(context, () async {
      final lock = int.parse(values['lock']!).clamp(30, 900);
      await db.execute(
        '''UPDATE gym_settings SET gym_name = ?, phone = ?,
           duplicate_card_fee = ?, lock_after_seconds = ? WHERE id = 1''',
        [values['name'], values['phone'], int.parse(values['fee']!), lock],
      );
      await db.audit(ref.read(sessionProvider), 'Paramètres modifiés',
          oldValue: 'Duplicata ${current.read<int>('duplicate_card_fee')}',
          newValue: 'Duplicata ${values['fee']}');
    });
    if (!ok) return;
    refreshData(ref);
    if (context.mounted) {
      showMessage(context,
          'Enregistré. Le délai de verrouillage change à la prochaine connexion.');
    }
  }

  Future<void> _addMethod(BuildContext context, WidgetRef ref) async {
    final values = await showFormDialog(
      context,
      title: 'Nouveau moyen de paiement',
      fields: const [Field('name', 'Nom')],
    );
    if (values == null || !context.mounted) return;
    final ok = await runSafely(context, () async {
      await ref.read(databaseProvider).insert(
          '''INSERT INTO payment_methods (name) VALUES (?)''',
          [values['name']]);
    });
    if (!ok || !context.mounted) return;
    refreshData(ref);
    showMessage(context, 'Moyen de paiement ajouté.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppPage(
      maxWidth: 560,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton.icon(
            onPressed: () => _editGym(context, ref),
            icon: const FaIcon(FontAwesomeIcons.building, size: 16),
            label: const Text("Modifier l'établissement"),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _addMethod(context, ref),
            icon: const FaIcon(FontAwesomeIcons.moneyBillWave, size: 16),
            label: const Text('Ajouter un moyen de paiement'),
          ),
        ],
      ),
    );
  }
}
