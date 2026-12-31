import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/media.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/logos.dart';
import '../../../shared/components/paged_list.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import 'gym_name.dart';

final _methodsProvider =
    FutureProvider.autoDispose<List<QueryRow>>((ref) {
  ref.watch(dataVersionProvider);
  return ref.watch(databaseProvider).rows(
      '''SELECT id, name, logo_path FROM payment_methods
         WHERE is_active = 1 ORDER BY id''');
});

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
    String? reason;
    if (fee != oldFee || lock != oldLock) {
      reason = await askReason(context, 'Motif de la modification');
      if (reason == null || !context.mounted) return;
      if (!await confirmPin(context, ref) || !context.mounted) return;
    }
    final ok = await runSafely(context, () async {
      await db.execute(
        '''UPDATE gym_settings SET gym_name = ?, phone = ?,
           duplicate_card_fee = ?, lock_after_seconds = ? WHERE id = 1''',
        [values['name'], values['phone'], fee, lock],
      );
      await db.audit(ref.read(sessionProvider), 'Paramètres modifiés',
          oldValue: 'Duplicata $oldFee', newValue: 'Duplicata $fee', reason: reason);
    });
    if (ok) refreshData(ref);
  }

  /// Le nom et la photo sont tous deux obligatoires.
  Future<void> _addMethod(BuildContext context, WidgetRef ref) async {
    final values = await showFormDialog(
      context,
      title: 'Nouveau moyen de paiement',
      confirm: 'Choisir la photo',
      fields: const [Field('name', 'Nom')],
    );
    if (values == null || !context.mounted) return;
    final name = values['name']!;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      final same = await db.rows('''SELECT id, is_active FROM payment_methods
          WHERE lower(name) = lower(?)''', [name]);
      if (same.isNotEmpty && same.first.read<int>('is_active') == 1) {
        throw StateError('Ce moyen de paiement existe déjà.');
      }
      if (!context.mounted) return;
      final photo = await pickImage(context);
      if (photo == null) {
        throw StateError('La photo est obligatoire.');
      }
      if (same.isEmpty) {
        await db.insert(
            '''INSERT INTO payment_methods (name, logo_path) VALUES (?, ?)''',
            [name, photo]);
      } else {
        // Un moyen supprimé auparavant est réactivé : son historique reste.
        await db.execute('''UPDATE payment_methods
            SET is_active = 1, logo_path = ? WHERE id = ?''',
            [photo, same.first.read<int>('id')]);
      }
      await db.audit(ref.read(sessionProvider), 'Moyen de paiement ajouté',
          newValue: name);
    });
    if (!ok || !context.mounted) return;
    refreshData(ref);
    showMessage(context, 'Moyen de paiement ajouté.');
  }

  Future<void> _changePhoto(
      BuildContext context, WidgetRef ref, int id, String name) async {
    final ok = await runSafely(context, () async {
      final photo = await pickImage(context);
      if (photo == null) return;
      final db = ref.read(databaseProvider);
      await db.execute(
          '''UPDATE payment_methods SET logo_path = ? WHERE id = ?''',
          [photo, id]);
      await db.audit(
          ref.read(sessionProvider), 'Photo du moyen de paiement modifiée',
          newValue: name);
    });
    if (ok) refreshData(ref);
  }

  /// Retiré des choix, mais conservé pour les anciens paiements.
  Future<void> _deleteMethod(
      BuildContext context, WidgetRef ref, int id, String name) async {
    final reason = await askReason(context, 'Supprimer « $name »');
    if (reason == null || !context.mounted) return;
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      final active = (await db.rows('''SELECT count(*) AS n
              FROM payment_methods WHERE is_active = 1'''))
          .single
          .read<int>('n');
      if (active <= 1) {
        throw StateError('Il faut garder au moins un moyen de paiement.');
      }
      await db.execute(
          '''UPDATE payment_methods SET is_active = 0 WHERE id = ?''', [id]);
      await db.audit(ref.read(sessionProvider), 'Moyen de paiement supprimé',
          oldValue: name, reason: reason);
    });
    if (ok) refreshData(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gym = ref.watch(gymProvider).valueOrNull;
    final logo = gym?.logo;
    final methods =
        ref.watch(_methodsProvider).valueOrNull ?? const <QueryRow>[];
    return AppPage(
      maxWidth: 560,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            child: Column(
              children: [
                if (logo != null)
                  CircleLogo(file: logo, size: 120)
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
          const SizedBox(height: 32),
          Text('Moyens de paiement',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          PagedColumn<QueryRow>(
            items: methods,
            itemBuilder: (m) {
              final id = m.read<int>('id');
              final name = m.read<String>('name');
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: MethodLogo(
                        name: name,
                        logo: m.readNullable<String>('logo_path')),
                    title: Text(name),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Changer la photo',
                          icon: const FaIcon(FontAwesomeIcons.camera,
                              size: 16),
                          onPressed: () =>
                              _changePhoto(context, ref, id, name),
                        ),
                        IconButton(
                          tooltip: 'Supprimer',
                          icon: const FaIcon(FontAwesomeIcons.trash,
                              size: 16),
                          onPressed: () =>
                              _deleteMethod(context, ref, id, name),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          FilledButton.icon(
            onPressed: () => _addMethod(context, ref),
            icon: const FaIcon(FontAwesomeIcons.plus, size: 16),
            label: const Text('Ajouter un moyen de paiement'),
          ),
        ],
      ),
    );
  }
}
