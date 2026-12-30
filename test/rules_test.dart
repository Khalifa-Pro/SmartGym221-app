import 'package:flutter_test/flutter_test.dart';
import 'package:smartgym221/core/licensing/license.dart';
import 'package:smartgym221/features/reports/data/report_builder.dart';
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

  test('la semaine commence le lundi', () {
    final (from, to) = ReportPeriod.week.range(DateTime(2026, 12, 30));
    expect(from, DateTime(2026, 12, 28));
    expect(to, DateTime(2027, 1, 4));
  });

  test('une licence expirée passe par la période de grâce', () {
    final License license = (
      id: '1',
      device: 'A',
      type: 'annual',
      expires: DateTime(2027, 1, 1),
    );
    expect(licenseState(license, 'A', DateTime(2027, 1, 10)),
        LicenseState.grace);
    expect(licenseState(license, 'A', DateTime(2027, 2, 1)),
        LicenseState.expired);
    expect(licenseState(license, 'B', DateTime(2026, 12, 1)),
        LicenseState.missing);
  });
}
