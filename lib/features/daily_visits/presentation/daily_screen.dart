import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/device.dart';
import '../../../core/security/secrets.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/logos.dart';
import '../../../shared/components/shareable_document.dart';
import '../../../shared/components/ui.dart';
import '../../licensing/presentation/license_screen.dart';
import '../../settings/presentation/gym_name.dart';
import '../../subscriptions/presentation/billing.dart';

typedef _Choices = ({
  List<QueryRow> rates,
  Map<String, String> methods,
  Map<String, String?> logos,
});

final _choicesProvider = FutureProvider.autoDispose<_Choices>((ref) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final methods = await db.rows(
      '''SELECT id, name, logo_path FROM payment_methods
      WHERE is_active = 1 ORDER BY id''');
  return (
    rates: await db.rows('''SELECT id, name, price FROM daily_rates
        WHERE is_active = 1 ORDER BY price'''),
    methods: {
      for (final m in methods) '${m.read<int>('id')}': m.read<String>('name'),
    },
    logos: {
      for (final m in methods)
        '${m.read<int>('id')}': m.readNullable<String>('logo_path'),
    },
  );
});

/// Accès journalier en mode accueil : nom et téléphone facultatifs.
class DailyScreen extends ConsumerStatefulWidget {
  const DailyScreen({super.key});

  @override
  ConsumerState<DailyScreen> createState() => _DailyScreenState();
}

class _DailyScreenState extends ConsumerState<DailyScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  var _key = randomHex(16);
  String? _rate;
  String? _method;
  var _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pay(String rate, String price, String method,
      String methodName) async {
    if (_busy) return;
    setState(() => _busy = true);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Paiement reçu ?'),
        content: Text('$price · $methodName'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      final name = _name.text.trim();
      final phone = _phone.text.trim();
      await runSafely(context, () async {
        await ensureLicensed(ref.read);
        final visitId = await ref.read(billingProvider).dailyVisit(
              key: _key,
              rateId: int.parse(rate),
              methodId: int.parse(method),
              deviceId: await deviceId(),
              clientName: name.isEmpty ? null : name,
              clientPhone: phone.isEmpty ? null : phone,
            );
        refreshData(ref);
        _key = randomHex(16);
        _name.clear();
        _phone.clear();
        if (!mounted) return;
        await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => ReceiptScreen(visitId: visitId),
        ));
      });
    }
    if (mounted) setState(() => _busy = false);
  }

  Widget _choice(Map<String, String> options, String selected,
      ValueChanged<String> onSelect,
      {Map<String, String?>? logos}) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final e in options.entries)
          ChoiceChip(
            label: Text(e.value),
            avatar: logos == null
                ? null
                : MethodLogo(name: e.value, logo: logos[e.key], size: 24),
            showCheckmark: logos == null,
            selected: e.key == selected,
            onSelected: (_) => onSelect(e.key),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accès journalier')),
      body: AsyncView<_Choices>(
        value: ref.watch(_choicesProvider),
        builder: (data) {
          if (data.rates.isEmpty) {
            return const AppPage(
              centered: true,
              child: Text(
                'Aucun tarif. Le gérant doit en créer un dans Abonnements.',
                textAlign: TextAlign.center,
              ),
            );
          }
          final rates = {
            for (final r in data.rates)
              '${r.read<int>('id')}':
                  '${r.read<String>('name')} · ${money(r.read<int>('price'))}',
          };
          final rate = rates.containsKey(_rate) ? _rate! : rates.keys.first;
          final method = data.methods.containsKey(_method)
              ? _method!
              : data.methods.keys.first;
          final price = money(data.rates
              .firstWhere((r) => '${r.read<int>('id')}' == rate)
              .read<int>('price'));
          return AppPage(
            maxWidth: 560,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'Nom (facultatif)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Téléphone (facultatif)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                _choice(rates, rate, (v) => setState(() => _rate = v)),
                const SizedBox(height: 20),
                _choice(
                    data.methods, method, (v) => setState(() => _method = v),
                    logos: data.logos),
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: _busy
                      ? null
                      : () =>
                          _pay(rate, price, method, data.methods[method]!),
                  child: Text('Encaisser $price'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

final _receiptProvider =
    FutureProvider.autoDispose.family<QueryRow, int>((ref, id) async {
  return (await ref.watch(databaseProvider).rows(
    '''SELECT v.receipt_number, v.client_name, v.created_at, p.amount,
       m.name AS method, m.logo_path AS method_logo FROM daily_visits v
       JOIN payments p ON p.id = v.payment_id
       JOIN payment_methods m ON m.id = p.method_id
       WHERE v.id = ?''',
    [id],
  ))
      .single;
});

class ReceiptScreen extends ConsumerWidget {
  const ReceiptScreen({super.key, required this.visitId});

  final int visitId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gym = ref.watch(gymProvider).valueOrNull ??
        (name: 'SMARTGYM+221', phone: null, logo: null);
    return AsyncView<QueryRow>(
      value: ref.watch(_receiptProvider(visitId)),
      builder: (r) {
        final number = r.read<String>('receipt_number');
        final client = r.readNullable<String>('client_name');
        return ShareableDocument(
          title: 'Reçu',
          fileName: 'recu-$number',
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DocumentHeader(gym: gym, subtitle: 'Reçu $number'),
              const SizedBox(height: 16),
              const Text('Séance journalière payée',
                  style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              if (client != null) Text(client),
              Text(money(r.read<int>('amount')),
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MethodLogo(
                    name: r.read<String>('method'),
                    logo: r.readNullable<String>('method_logo'),
                    size: 36,
                  ),
                  const SizedBox(width: 8),
                  Text(r.read<String>('method')),
                ],
              ),
              Text(frDateTime(r.read<int>('created_at'))),
            ],
          ),
        );
      },
    );
  }
}