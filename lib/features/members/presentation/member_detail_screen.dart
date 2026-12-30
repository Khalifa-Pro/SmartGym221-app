import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/security/secrets.dart';
import '../../../core/services/media.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import '../../licensing/presentation/license_screen.dart';
import '../../membership_cards/presentation/card_screen.dart';
import '../../subscriptions/presentation/billing.dart';
import 'member_form.dart';

typedef _Detail = ({
  QueryRow? member,
  List<QueryRow> subscriptions,
  List<QueryRow> visits,
  List<QueryRow> payments,
  QueryRow? card,
});

final _detailProvider =
    FutureProvider.autoDispose.family<_Detail, int>((ref, id) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final member = await db.rows('''SELECT id, member_code, first_name, last_name,
      phone, email, is_active, photo_path FROM members WHERE id = ?''', [id]);
  final card = await db.rows('''SELECT card_number, token FROM membership_cards
      WHERE member_id = ? AND status = 'active' ''', [id]);
  return (
    member: member.isEmpty ? null : member.first,
    subscriptions: await db.rows('''SELECT p.name, s.price, s.start_date,
        s.end_date, s.status FROM subscriptions s
        JOIN subscription_plans p ON p.id = s.plan_id
        WHERE s.member_id = ? ORDER BY s.end_date DESC''', [id]),
    visits: await db.rows('''SELECT result, scanned_at FROM attendance_logs
        WHERE member_id = ? ORDER BY scanned_at DESC LIMIT 10''', [id]),
    card: card.isEmpty ? null : card.first,
    payments: await db.rows('''SELECT p.amount, p.kind, p.purpose, p.created_at,
        x.name AS method FROM payments p
        JOIN payment_methods x ON x.id = p.method_id
        WHERE p.member_id = ? ORDER BY p.id DESC''', [id]),
  );
});

class MemberDetailScreen extends ConsumerWidget {
  const MemberDetailScreen({super.key, required this.memberId});

  final int memberId;

  Future<void> _subscribe(BuildContext context, WidgetRef ref) async {
    final plans = await ref.read(databaseProvider).rows(
          '''SELECT id, name, price FROM subscription_plans
             WHERE is_active = 1 ORDER BY price''',
        );
    final methods = await paymentMethods(ref);
    if (!context.mounted) return;
    if (plans.isEmpty) {
      showMessage(context, "Créez d'abord une formule dans Abonnements.");
      return;
    }
    final key = randomHex(16);
    final values = await showFormDialog(
      context,
      title: 'Abonnement',
      confirm: 'Encaisser',
      fields: [
        Field('plan', 'Formule', options: {
          for (final p in plans)
            '${p.read<int>('id')}':
                '${p.read<String>('name')} · ${money(p.read<int>('price'))}',
        }),
        Field('method', 'Moyen de paiement', options: methods),
      ],
    );
    if (values == null || !context.mounted) return;
    final ok = await runSafely(
      context,
      () async {
        await ensureLicensed(ref.read);
        await ref.read(billingProvider).subscribe(
              key: key,
              memberId: memberId,
              planId: int.parse(values['plan']!),
              methodId: int.parse(values['method']!),
              userId: ref.read(sessionProvider)!,
            );
      },
    );
    if (!ok) return;
    refreshData(ref);
    if (context.mounted) showMessage(context, 'Abonnement enregistré.');
  }

  Future<void> _duplicate(BuildContext context, WidgetRef ref) async {
    if (!await confirmPin(context, ref)) return;
    final fee = (await ref.read(databaseProvider).rows(
              '''SELECT duplicate_card_fee FROM gym_settings WHERE id = 1''',
            ))
        .single
        .read<int>('duplicate_card_fee');
    final methods = await paymentMethods(ref);
    if (!context.mounted) return;
    final key = randomHex(16);
    final values = await showFormDialog(
      context,
      title: 'Duplicata : ${money(fee)}',
      confirm: 'Confirmer',
      fields: [Field('method', 'Moyen de paiement', options: methods)],
    );
    if (values == null || !context.mounted) return;
    final ok = await runSafely(
      context,
      () async {
        await ensureLicensed(ref.read);
        await ref.read(billingProvider).duplicateCard(
              key: key,
              memberId: memberId,
              methodId: int.parse(values['method']!),
              userId: ref.read(sessionProvider)!,
            );
      },
    );
    if (ok) refreshData(ref);
  }

  Future<void> _toggle(
      BuildContext context, WidgetRef ref, bool active) async {
    // Réversible et journalisé : une simple confirmation suffit.
    final confirmed = await confirmAction(context,
        active ? 'Désactiver cet adhérent ?' : 'Réactiver cet adhérent ?');
    if (!confirmed || !context.mounted) return;
    final db = ref.read(databaseProvider);
    final ok = await runSafely(context, () async {
      await db.execute('''UPDATE members SET is_active = ? WHERE id = ?''',
          [active ? 0 : 1, memberId]);
      await db.audit(ref.read(sessionProvider),
          active ? 'Adhérent désactivé' : 'Adhérent réactivé',
          newValue: 'Adhérent $memberId');
    });
    if (ok) refreshData(ref);
  }

  Future<String?> _photo(BuildContext context, WidgetRef ref) async {
    String? name;
    await runSafely(context, () async {
      name = await pickImage(context);
      if (name == null) return;
      await ref.read(databaseProvider).execute(
          '''UPDATE members SET photo_path = ? WHERE id = ?''',
          [name, memberId]);
      refreshData(ref);
    });
    return name;
  }

  /// La carte exige une photo : on la demande si elle manque.
  Future<void> _card(BuildContext context, WidgetRef ref, QueryRow member,
      QueryRow card, String name) async {
    final folder = await ref.read(appFolderProvider.future);
    if (!context.mounted) return;
    var photo = member.readNullable<String>('photo_path');
    if (photo == null || !mediaFile(folder, photo).existsSync()) {
      showMessage(context, "Ajoutez d'abord la photo de l'adhérent.");
      photo = await _photo(context, ref);
    }
    if (photo == null || !context.mounted) return;
    final file = mediaFile(folder, photo);
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        builder: (_) => CardScreen(
          memberName: name,
          memberCode: member.read<String>('member_code'),
          cardNumber: card.read<String>('card_number'),
          token: card.read<String>('token'),
          photo: file,
        ),
      ),
    );
  }

  Future<void> _pause(
      BuildContext context, WidgetRef ref, bool suspended) async {
    final confirmed = await confirmAction(
        context,
        suspended
            ? 'Reprendre cet abonnement ?'
            : 'Suspendre cet abonnement ?');
    if (!confirmed || !context.mounted) return;
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final billing = ref.read(billingProvider);
    final user = ref.read(sessionProvider)!;
    final ok = await runSafely(
        context,
        () => suspended
            ? billing.resume(memberId, user)
            : billing.suspend(memberId, user));
    if (ok) refreshData(ref);
  }

  Widget _action(String label, IconData icon, VoidCallback onPressed) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: FaIcon(icon, size: 15),
      label: Text(label),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    return AsyncView<_Detail>(
      value: ref.watch(_detailProvider(memberId)),
      builder: (data) {
        final m = data.member;
        if (m == null) return const Center(child: Text('Adhérent introuvable'));
        final name =
            '${m.read<String>('first_name')} ${m.read<String>('last_name')}';
        final active = m.read<int>('is_active') == 1;
        final card = data.card;
        final suspended = data.subscriptions
            .any((s) => s.read<String>('status') == 'suspended');
        final folder = ref.watch(appFolderProvider).valueOrNull;
        final photo = m.readNullable<String>('photo_path');
        return AppPage(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (folder != null && photo != null) ...[
                      CircleAvatar(
                        radius: 48,
                        backgroundImage: FileImage(mediaFile(folder, photo)),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Text(name, style: text.headlineSmall),
                    Text('${m.read<String>('member_code')} · '
                        '${m.read<String>('phone')}'),
                    if (!active) const Text('Adhérent désactivé'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (active)
                    _action(
                      data.subscriptions.isEmpty ? 'Souscrire' : 'Renouveler',
                      FontAwesomeIcons.rotate,
                      () => _subscribe(context, ref),
                    ),
                  if (card != null) ...[
                    _action('Carte', FontAwesomeIcons.qrcode,
                        () => _card(context, ref, m, card, name)),
                    if (active)
                      _action('Duplicata', FontAwesomeIcons.copy,
                          () => _duplicate(context, ref)),
                  ],
                  if (data.subscriptions.isNotEmpty)
                    _action(
                      suspended ? 'Reprendre' : 'Suspendre',
                      suspended
                          ? FontAwesomeIcons.play
                          : FontAwesomeIcons.pause,
                      () => _pause(context, ref, suspended),
                    ),
                  _action('Photo', FontAwesomeIcons.camera,
                      () => _photo(context, ref)),
                  _action('Modifier', FontAwesomeIcons.pen,
                      () => editMember(context, ref, m)),
                  _action(
                    active ? 'Désactiver' : 'Réactiver',
                    active
                        ? FontAwesomeIcons.userSlash
                        : FontAwesomeIcons.userCheck,
                    () => _toggle(context, ref, active),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text('Abonnements', style: text.titleLarge),
              if (data.subscriptions.isEmpty) const Text('Aucun abonnement.'),
              for (final s in data.subscriptions)
                ListTile(
                  title: Text('${s.read<String>('name')} · '
                      '${money(s.read<int>('price'))}'),
                  subtitle: Text('Du ${frDate(s.read<String>('start_date'))} '
                      'au ${frDate(s.read<String>('end_date'))}'
                      '${const {'suspended': ' · suspendu', 'cancelled': ' · annulé'}[s.read<String>('status')] ?? ''}'),
                ),
              const SizedBox(height: 16),
              Text('Paiements', style: text.titleLarge),
              if (data.payments.isEmpty) const Text('Aucun paiement.'),
              for (final p in data.payments)
                ListTile(
                  title: Text(money(p.read<String>('kind') == 'payment'
                      ? p.read<int>('amount')
                      : -p.read<int>('amount'))),
                  subtitle: Text(
                      '${p.read<String>('purpose') == 'subscription' ? 'Abonnement' : 'Duplicata ou autre'}'
                      ' · ${p.read<String>('method')} · '
                      '${frDateTime(p.read<int>('created_at'))}'),
                ),
              const SizedBox(height: 16),
              Text('Derniers passages', style: text.titleLarge),
              if (data.visits.isEmpty) const Text('Aucun passage.'),
              for (final v in data.visits)
                ListTile(
                  title: Text(frDateTime(v.read<int>('scanned_at'))),
                  subtitle: Text(v.read<String>('result') == 'granted'
                      ? 'Accès autorisé'
                      : 'Accès refusé'),
                ),
            ],
          ),
        );
      },
    );
  }
}
