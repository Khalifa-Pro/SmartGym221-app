import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/media.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import 'gym_name.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _logo(BuildContext context, WidgetRef ref) async {
    final ok = await runSafely(context, () async {
      final name = await pickImage(context);
      if (name == null) return;
      await ref.read(databaseProvider).execute(
          '''UPDATE gym_settings SET logo_path = ? WHERE id = 1''', [name]);
    });
    if (ok) refreshData(ref);
  }

  Future<void> _editGym(BuildContext context, WidgetRef ref) async {
    final db = ref.read(databaseProvider);
    final current = (await db.rows('''SELECT gym_name, phone,
        duplicate_card_fee, lock_after_seconds FROM gym_settings
        WHERE id = 1'''))
        .single;
    if (!context.mounted) return;
    final oldFee = current.read<int>('duplicate_card_fee');
    final oldLock = current.read<int>('lock_after_seconds');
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
            number: true, initial: '$oldFee'),
        Field('lock', 'Verrouillage après (secondes)',
            number: true, initial: '$oldLock'),
      ],
    );
    if (values == null || !context.mounted) return;
    final fee = int.parse(values['fee']!);
    final lock = int.parse(values['lock']!).clamp(30, 900);
    // Le PIN n'est demandé que si un montant ou la sécurité change.
    if (fee != oldFee || lock != oldLock) {
      if (!await confirmPin(context, ref) || !context.mounted) return;
    }
    final ok = await runSafely(context, () async {
      await db.execute(
        '''UPDATE gym_settings SET gym_name = ?, phone = ?,
           duplicate_card_fee = ?, lock_after_seconds = ? WHERE id = 1''',
        [values['name'], values['phone'], fee, lock],
      );
      await db.audit(ref.read(sessionProvider), 'Paramètres modifiés',
          oldValue: 'Duplicata $oldFee', newValue: 'Duplicata $fee');
    });
    if (ok) refreshData(ref);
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
    final gym = ref.watch(gymProvider).valueOrNull;
    final logo = gym?.logo;
    return AppPage(
      maxWidth: 560,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Column(
              children: [
                if (logo != null)
                  Image.file(logo, height: 120, fit: BoxFit.contain)
                else
                  const Text('Aucun logo de la salle'),
                const SizedBox(height: 8),
                Text(gym?.name ?? '',
                    style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => _logo(context, ref),
            icon: const FaIcon(FontAwesomeIcons.image, size: 16),
            label: const Text('Choisir le logo de la salle'),
          ),
          const SizedBox(height: 12),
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
