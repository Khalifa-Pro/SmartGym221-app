import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/queries.dart';
import '../../../core/database/sql.dart';
import '../../../core/security/secrets.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/logos.dart';
import '../../../shared/components/paged_list.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import '../../daily_visits/presentation/daily_screen.dart';
import '../../subscriptions/presentation/billing.dart';

class PaymentsScreen extends ConsumerWidget {
  const PaymentsScreen({super.key});

  static const _purposes = {
    'subscription': 'Abonnement',
    'daily': 'Séance journalière',
    'duplicate_card': 'Duplicata',
    'other': 'Autre',
  };

  static const _kinds = {
    'payment': '',
    'cancellation': 'Annulation · ',
    'refund': 'Remboursement · ',
  };

  Future<void> _reverse(
      BuildContext context, WidgetRef ref, QueryRow payment) async {
    final key = randomHex(16);
    final values = await showFormDialog(
      context,
      title: 'Annuler ou rembourser',
      confirm: 'Continuer',
      fields: const [
        Field('kind', 'Opération', options: {
          'cancellation': 'Annuler le paiement',
          'refund': 'Rembourser un montant',
        }),
        Field('amount', 'Montant à rembourser (FCFA)',
            required: false, number: true),
        Field('reason', 'Motif'),
      ],
    );
    if (values == null || !context.mounted) return;
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final ok = await runSafely(
      context,
      () => ref.read(billingProvider).reverse(
            key: key,
            paymentId: payment.read<int>('id'),
            kind: values['kind']!,
            amount: int.tryParse(values['amount']!),
            reason: values['reason']!,
            userId: ref.read(sessionProvider)!,
          ),
    );
    if (ok) refreshData(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PagedList(
      query: paymentsQuery,
      hint: 'Numéro, adhérent ou moyen de paiement',
      itemBuilder: (p) {
        final kind = p.read<String>('kind');
        final sign = kind == 'payment' ? 1 : -1;
        final visit = p.readNullable<int>('visit_id');
        return AppCard(
          padding: const EdgeInsets.all(14),
          onTap:
              kind == 'payment' ? () => _reverse(context, ref, p) : null,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MethodLogo(
                name: p.read<String>('method'),
                logo: p.readNullable<String>('method_logo'),
                size: 44,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(money(sign * p.read<int>('amount')),
                        style: Theme.of(context).textTheme.titleLarge),
                    Text('${_kinds[kind]}'
                        '${_purposes[p.read<String>('purpose')]} · '
                        '${p.read<String>('method')} ${p.read<String>('member')}'),
                    Text('${frDateTime(p.read<int>('created_at'))} · '
                        '${p.read<String>('transaction_number')}'),
                    if (visit != null)
                      TextButton.icon(
                        icon: const FaIcon(FontAwesomeIcons.receipt, size: 14),
                        label: const Text('Voir et partager le reçu'),
                        onPressed: () =>
                            Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ReceiptScreen(visitId: visit),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
