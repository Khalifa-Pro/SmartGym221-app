import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartgym221/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> addPayment() => db.customStatement(
        'INSERT INTO payments (transaction_number, idempotency_key, kind, '
        "purpose, amount, method_id, created_at) "
        "VALUES ('T1', 'K1', 'payment', 'daily', 2000, 1, 0)",
      );

  test('les moyens de paiement de base sont créés', () async {
    final rows =
        await db.customSelect('SELECT name FROM payment_methods').get();
    expect(rows, hasLength(3));
  });

  test('un paiement ne peut pas être supprimé', () async {
    await addPayment();
    await expectLater(
      db.customStatement('DELETE FROM payments'),
      throwsA(anything),
    );
  });

  test('la même opération ne peut pas être encaissée deux fois', () async {
    await addPayment();
    await expectLater(addPayment(), throwsA(anything));
  });
}
