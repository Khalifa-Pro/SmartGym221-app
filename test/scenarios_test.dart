import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartgym221/core/database/app_database.dart';
import 'package:smartgym221/core/database/sql.dart';
import 'package:smartgym221/features/members/data/members_repository.dart';
import 'package:smartgym221/features/qr_scanner/data/access_repository.dart';
import 'package:smartgym221/features/qr_scanner/domain/access_rules.dart';
import 'package:smartgym221/features/subscriptions/data/billing_repository.dart';

void main() {
  late AppDatabase db;
  late BillingRepository billing;
  late AccessRepository access;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    billing = BillingRepository(db);
    access = AccessRepository(db);
    await db.insert(
      '''INSERT INTO users (full_name, pin_hash, pin_salt, created_at)
         VALUES ('Gérant', 'h', 's', 0)''',
      [],
    );
    await db.insert(
      '''INSERT INTO members (member_code, first_name, last_name, phone,
         registered_at) VALUES ('ADH-1', 'Awa', 'Diop', '770000000', 0)''',
      [],
    );
    await db.insert(
      '''INSERT INTO subscription_plans
         (name, duration_value, duration_unit, price)
         VALUES ('Mensuel', 1, 'month', 15000)''',
      [],
    );
    await db.insert(
      '''INSERT INTO daily_rates (name, price) VALUES ('Séance', 2000)''',
      [],
    );
  });
  tearDown(() => db.close());

  Future<String> subscribeAndToken() async {
    await billing.subscribe(
        key: 'k1', memberId: 1, planId: 1, methodId: 1, userId: 1);
    final card = (await db.rows(
            '''SELECT token FROM membership_cards WHERE status = 'active' '''))
        .single;
    return card.read<String>('token');
  }

  Future<AccessResult> scan(String token) async =>
      (await access.scan(token, deviceId: 'test')).result;

  test('abonnement puis scan autorisé', () async {
    expect(await scan(await subscribeAndToken()), AccessResult.granted);
  });

  test('duplicata : l’ancienne carte est révoquée', () async {
    final old = await subscribeAndToken();
    await billing.duplicateCard(
        key: 'k2', memberId: 1, methodId: 1, userId: 1);
    expect(await scan(old), AccessResult.revokedCard);
  });

  test('suspension puis reprise', () async {
    final token = await subscribeAndToken();
    await billing.suspend(1, 1);
    expect(await scan(token), AccessResult.expired);
    await billing.resume(1, 1);
    expect(await scan(token), AccessResult.granted);
  });

  test('séance journalière : un paiement, aucune carte', () async {
    await billing.dailyVisit(
        key: 'd1', rateId: 1, methodId: 1, deviceId: 'test');
    expect(await db.rows('''SELECT id FROM membership_cards'''), isEmpty);
    expect(await db.rows('''SELECT id FROM payments'''), hasLength(1));
    expect(await db.rows('''SELECT id FROM cash_transactions'''), hasLength(1));
  });

  test('suppression : carte refusée, historique et motif conservés', () async {
    final token = await subscribeAndToken();
    await deleteMember(db, 1, 1, 'Départ');
    expect(await scan(token), AccessResult.revokedCard);
    expect(await db.rows('''SELECT id FROM payments'''), hasLength(1));
    final log = await db.rows(
        '''SELECT reason FROM audit_logs
           WHERE action_name = 'Adhérent supprimé' ''');
    expect(log.single.read<String>('reason'), 'Départ');
    await expectLater(
        db.execute('''DELETE FROM members''', []), throwsA(anything));
  });

  test('une annulation annule aussi l’abonnement', () async {
    final token = await subscribeAndToken();
    await billing.reverse(
        key: 'r1',
        paymentId: 1,
        kind: 'cancellation',
        reason: 'erreur',
        userId: 1);
    expect(await scan(token), AccessResult.expired);
  });
}
