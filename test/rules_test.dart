import 'package:flutter_test/flutter_test.dart';
import 'package:smartgym221/features/qr_scanner/domain/access_rules.dart';
import 'package:smartgym221/features/subscriptions/domain/period.dart';

void main() {
  test('un mois couvre du 29/12 au 28/01', () {
    final p = nextPeriod(
        today: DateTime(2026, 12, 29), value: 1, unit: 'month');
    expect(p.end, DateTime(2027, 1, 28));
  });

  test('le 31 janvier plus un mois finit fin février', () {
    final p =
        nextPeriod(today: DateTime(2027, 1, 31), value: 1, unit: 'month');
    expect(p.end, DateTime(2027, 2, 28));
  });

  test('un renouvellement anticipé suit la période en cours', () {
    final p = nextPeriod(
      today: DateTime(2027, 1, 10),
      currentEnd: DateTime(2027, 1, 28),
      value: 7,
      unit: 'day',
    );
    expect(p.start, DateTime(2027, 1, 29));
    expect(p.end, DateTime(2027, 2, 4));
  });

  test('une carte révoquée est refusée', () {
    final result = evaluateAccess(
      cardExists: true,
      cardActive: false,
      memberActive: true,
      hasValidSubscription: true,
    );
    expect(result, AccessResult.revokedCard);
  });
}
