import '../../../core/database/app_database.dart';
import '../../../core/database/sql.dart';
import '../../../core/security/secrets.dart';
import '../../../core/utils/format.dart';
import '../domain/period.dart';

/// Opérations financières. Chacune est atomique ; la clé d'opération empêche
/// d'encaisser deux fois la même demande.
class BillingRepository {
  const BillingRepository(this.db);

  final AppDatabase db;

  Future<int> _pay({
    required String key,
    required String purpose,
    required int amount,
    required int methodId,
    int? memberId,
    int? userId,
  }) {
    return db.insert(
      '''INSERT INTO payments (transaction_number, idempotency_key, kind,
         purpose, amount, member_id, method_id, user_id, created_at)
         VALUES (?, ?, 'payment', ?, ?, ?, ?, ?, ?)''',
      [
        'TX-${nowSeconds()}-${randomHex(3).toUpperCase()}',
        key,
        purpose,
        amount,
        memberId,
        methodId,
        userId,
        nowSeconds(),
      ],
    );
  }

  Future<void> _newCard(int memberId) async {
    await db.insert(
      '''INSERT INTO membership_cards (member_id, card_number, token, issued_at)
         VALUES (?, ?, ?, ?)''',
      [
        memberId,
        'C-${randomHex(4).toUpperCase()}',
        randomHex(32),
        nowSeconds(),
      ],
    );
  }

  Future<bool> _hasCard(int memberId) async => (await db.rows(
        '''SELECT id FROM membership_cards
           WHERE member_id = ? AND status = 'active' ''',
        [memberId],
      ))
          .isNotEmpty;

  /// Souscription ou rechargement : la carte existante est conservée.
  Future<void> subscribe({
    required String key,
    required int memberId,
    required int planId,
    required int methodId,
    required int userId,
  }) {
    return db.transaction(() async {
      final plan = (await db.rows(
        '''SELECT price, duration_value, duration_unit FROM subscription_plans
           WHERE id = ? AND is_active = 1''',
        [planId],
      ))
          .single;
      final price = plan.read<int>('price');
      final suspended = await db.rows(
        '''SELECT id FROM subscriptions
           WHERE member_id = ? AND status = 'suspended' ''',
        [memberId],
      );
      if (suspended.isNotEmpty) {
        throw StateError('Reprenez d’abord l’abonnement suspendu.');
      }
      final current = (await db.rows(
        '''SELECT max(end_date) AS last_end FROM subscriptions
           WHERE member_id = ? AND status = 'active' ''',
        [memberId],
      ))
          .single
          .readNullable<String>('last_end');
      final period = nextPeriod(
        today: DateTime.now(),
        currentEnd: current == null ? null : DateTime.parse(current),
        value: plan.read<int>('duration_value'),
        unit: plan.read<String>('duration_unit'),
      );
      final paymentId = await _pay(
        key: key,
        purpose: 'subscription',
        amount: price,
        methodId: methodId,
        memberId: memberId,
        userId: userId,
      );
      await db.insert(
        '''INSERT INTO subscriptions (member_id, plan_id, payment_id, price,
           start_date, end_date, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)''',
        [
          memberId,
          planId,
          paymentId,
          price,
          isoDate(period.start),
          isoDate(period.end),
          nowSeconds(),
        ],
      );
      if (!await _hasCard(memberId)) await _newCard(memberId);
    });
  }

  /// Duplicata : encaisse les frais, révoque l'ancienne carte, en crée une.
  Future<void> duplicateCard({
    required String key,
    required int memberId,
    required int methodId,
    required int userId,
    String? reason,
  }) {
    return db.transaction(() async {
      final fee = (await db.rows(
        '''SELECT duplicate_card_fee FROM gym_settings WHERE id = 1''',
      ))
          .single
          .read<int>('duplicate_card_fee');
      if (fee > 0) {
        await _pay(
          key: key,
          purpose: 'duplicate_card',
          amount: fee,
          methodId: methodId,
          memberId: memberId,
          userId: userId,
        );
      }
      await db.execute(
        '''UPDATE membership_cards SET status = 'revoked', revoked_at = ?
           WHERE member_id = ? AND status = 'active' ''',
        [nowSeconds(), memberId],
      );
      await _newCard(memberId);
      await db.audit(userId, 'Duplicata de carte',
          newValue:
              '${await db.memberLabel(memberId)}, frais ${money(fee)}',
          reason: reason);
    });
  }

  /// Suspend les périodes en cours et à venir : l'accès est refusé.
  Future<void> suspend(int memberId, int userId,
      {DateTime? now, String? reason}) {
    final today = isoDate(now ?? DateTime.now());
    return db.transaction(() async {
      final changed = await db.execute(
        '''UPDATE subscriptions SET status = 'suspended', suspended_on = ?
           WHERE member_id = ? AND status = 'active' AND end_date >= ?''',
        [today, memberId, today],
      );
      if (changed == 0) throw StateError('Aucun abonnement à suspendre.');
      await db.audit(userId, 'Abonnement suspendu',
          newValue: await db.memberLabel(memberId), reason: reason);
    });
  }

  /// Reprend les abonnements en ajoutant les jours de suspension.
  Future<void> resume(int memberId, int userId,
      {DateTime? now, String? reason}) {
    final current = now ?? DateTime.now();
    return db.transaction(() async {
      final rows = await db.rows(
        '''SELECT id, start_date, end_date, suspended_on FROM subscriptions
           WHERE member_id = ? AND status = 'suspended' ''',
        [memberId],
      );
      for (final r in rows) {
        final since = DateTime.parse(r.read<String>('suspended_on'));
        // Calcul en UTC pour compter des jours entiers.
        final days = DateTime.utc(current.year, current.month, current.day)
            .difference(DateTime.utc(since.year, since.month, since.day))
            .inDays;
        String shift(String iso) {
          final d = DateTime.parse(iso);
          return isoDate(DateTime(d.year, d.month, d.day + days));
        }

        final start = r.read<String>('start_date');
        final notStarted =
            start.compareTo(r.read<String>('suspended_on')) > 0;
        await db.execute(
          '''UPDATE subscriptions SET status = 'active', suspended_on = NULL,
             start_date = ?, end_date = ? WHERE id = ?''',
          [
            notStarted ? shift(start) : start,
            shift(r.read<String>('end_date')),
            r.read<int>('id'),
          ],
        );
      }
      await db.audit(userId, 'Abonnement repris',
          newValue: await db.memberLabel(memberId), reason: reason);
    });
  }

  /// Annulation (solde restant) ou remboursement partiel : le paiement
  /// d'origine reste intact.
  Future<void> reverse({
    required String key,
    required int paymentId,
    required String kind,
    required String reason,
    required int userId,
    int? amount,
  }) {
    return db.transaction(() async {
      final original = (await db.rows(
        '''SELECT amount, purpose, member_id, method_id,
           (SELECT coalesce(sum(amount), 0) FROM payments r
             WHERE r.reverses_payment_id = p.id) AS reversed
           FROM payments p WHERE id = ? AND kind = 'payment' ''',
        [paymentId],
      ))
          .single;
      final left =
          original.read<int>('amount') - original.read<int>('reversed');
      final value = kind == 'cancellation' ? left : (amount ?? 0);
      if (value <= 0 || value > left) {
        throw StateError('Montant invalide. Reste : ${money(left)}');
      }
      await db.insert(
        '''INSERT INTO payments (transaction_number, idempotency_key, kind,
           purpose, amount, member_id, method_id, user_id,
           reverses_payment_id, reason, created_at)
           VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)''',
        [
          'TX-${nowSeconds()}-${randomHex(3).toUpperCase()}',
          key,
          kind,
          original.read<String>('purpose'),
          value,
          original.readNullable<int>('member_id'),
          original.read<int>('method_id'),
          userId,
          paymentId,
          reason,
          nowSeconds(),
        ],
      );
      if (kind == 'cancellation') {
        await db.execute(
          '''UPDATE subscriptions SET status = 'cancelled'
             WHERE payment_id = ?''',
          [paymentId],
        );
      }
      await db.audit(
          userId, kind == 'refund' ? 'Remboursement' : 'Annulation',
          newValue: 'Paiement $paymentId : ${money(value)}', reason: reason);
    });
  }

  /// Séance à l'unité : paiement, reçu et présence, sans carte.
  Future<int> dailyVisit({
    required String key,
    required int rateId,
    required int methodId,
    required String deviceId,
    String? clientName,
    String? clientPhone,
  }) {
    return db.transaction(() async {
      final price = (await db.rows(
        '''SELECT price FROM daily_rates WHERE id = ? AND is_active = 1''',
        [rateId],
      ))
          .single
          .read<int>('price');
      final paymentId = await _pay(
        key: key,
        purpose: 'daily',
        amount: price,
        methodId: methodId,
      );
      final visitId = await db.insert(
        '''INSERT INTO daily_visits (receipt_number, client_name, client_phone,
           rate_id, payment_id, created_at) VALUES (?, ?, ?, ?, ?, ?)''',
        [
          'R-${isoDate(DateTime.now()).replaceAll('-', '')}-$paymentId',
          clientName,
          clientPhone,
          rateId,
          paymentId,
          nowSeconds(),
        ],
      );
      await db.insert(
        '''INSERT INTO attendance_logs
           (daily_visit_id, result, device_id, scanned_at)
           VALUES (?, 'granted', ?, ?)''',
        [visitId, deviceId, nowSeconds()],
      );
      return visitId;
    });
  }
}
