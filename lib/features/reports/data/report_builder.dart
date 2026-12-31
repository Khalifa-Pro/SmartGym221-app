import '../../../core/database/app_database.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';

enum ReportKind {
  activity('Activité et finances'),
  payments('Encaissements'),
  expenses('Dépenses'),
  attendance('Fréquentation'),
  members('Liste des adhérents'),
  subscriptions('Abonnements'),
  closures('Clôtures de caisse');

  const ReportKind(this.label);
  final String label;
}

enum ReportPeriod {
  day('Journalier'),
  week('Hebdomadaire'),
  month('Mensuel'),
  year('Annuel');

  const ReportPeriod(this.label);
  final String label;

  /// Début inclus, fin exclue.
  (DateTime, DateTime) range(DateTime d) => switch (this) {
        day => (
            DateTime(d.year, d.month, d.day),
            DateTime(d.year, d.month, d.day + 1)
          ),
        week => (
            DateTime(d.year, d.month, d.day - d.weekday + 1),
            DateTime(d.year, d.month, d.day - d.weekday + 8)
          ),
        month => (DateTime(d.year, d.month), DateTime(d.year, d.month + 1)),
        year => (DateTime(d.year), DateTime(d.year + 1)),
      };
}

class Report {
  const Report({
    required this.title,
    required this.period,
    required this.headers,
    required this.rows,
    required this.totals,
  });

  final String title;
  final String period;
  final List<String> headers;

  /// Les montants restent des entiers pour rester calculables dans Excel.
  final List<List<Object>> rows;
  final List<(String, int)> totals;
}

Future<Report> buildReport(AppDatabase db, ReportKind kind,
    ReportPeriod period, DateTime date) async {
  final (from, to) = period.range(date);
  final seconds = <Object?>[toSeconds(from), toSeconds(to)];
  final days = <Object?>[isoDate(from), isoDate(to)];
  final label = 'Du ${frDate(isoDate(from))} au '
      '${frDate(isoDate(DateTime(to.year, to.month, to.day - 1)))}';

  Report report(List<String> headers, List<List<Object>> rows,
          List<(String, int)> totals, [String? when]) =>
      Report(
        title: kind.label,
        period: when ?? label,
        headers: headers,
        rows: rows,
        totals: totals,
      );

  Future<int> number(String sql, List<Object?> args) async =>
      (await db.rows(sql, args)).single.read<int>('n');

  switch (kind) {
    case ReportKind.activity:
    case ReportKind.payments:
      final data = await db.rows(
        '''SELECT p.transaction_number, p.created_at, p.purpose, p.kind,
           m.name AS method,
           CASE WHEN p.kind = 'payment' THEN p.amount ELSE -p.amount END
             AS amount
           FROM payments p JOIN payment_methods m ON m.id = p.method_id
           WHERE p.created_at >= ? AND p.created_at < ?
           ORDER BY p.created_at''',
        seconds,
      );
      var income = 0;
      final byMethod = <String, int>{};
      for (final r in data) {
        final amount = r.read<int>('amount');
        income += amount;
        final method = r.read<String>('method');
        byMethod[method] = (byMethod[method] ?? 0) + amount;
      }
      final totals = <(String, int)>[
        ('Total encaissé (FCFA)', income),
        for (final e in byMethod.entries) ('${e.key} (FCFA)', e.value),
        ('Nombre de transactions', data.length),
      ];
      if (kind == ReportKind.activity) {
        final spent = await number(
          '''SELECT coalesce(sum(amount), 0) AS n FROM expenses
             WHERE cancelled_at IS NULL AND spent_on >= ? AND spent_on < ?''',
          days,
        );
        final entries = await number(
          '''SELECT count(*) AS n FROM attendance_logs
             WHERE result = 'granted' AND scanned_at >= ?
             AND scanned_at < ?''',
          seconds,
        );
        final joined = await number(
          '''SELECT count(*) AS n FROM members
             WHERE registered_at >= ? AND registered_at < ?''',
          seconds,
        );
        totals.addAll([
          ('Dépenses (FCFA)', spent),
          ('Solde (FCFA)', income - spent),
          ('Présences', entries),
          ('Nouveaux adhérents', joined),
        ]);
      }
      const purposes = {
        'subscription': 'Abonnement',
        'daily': 'Séance',
        'duplicate_card': 'Duplicata',
        'other': 'Autre',
      };
      return report(
        ['Date', 'Numéro', 'Motif', 'Moyen', 'Montant'],
        [
          for (final r in data)
            [
              frDateTime(r.read<int>('created_at')),
              r.read<String>('transaction_number'),
              '${purposes[r.read<String>('purpose')]}'
                  '${r.read<String>('kind') == 'payment' ? '' : ' (retour)'}',
              r.read<String>('method'),
              r.read<int>('amount'),
            ],
        ],
        totals,
      );
    case ReportKind.expenses:
      final data = await db.rows(
        '''SELECT spent_on, label, category, amount FROM expenses
           WHERE cancelled_at IS NULL AND spent_on >= ? AND spent_on < ?
           ORDER BY spent_on''',
        days,
      );
      return report(
        ['Date', 'Libellé', 'Catégorie', 'Montant'],
        [
          for (final r in data)
            [
              frDate(r.read<String>('spent_on')),
              r.read<String>('label'),
              const {
                'electricity': 'Électricité',
                'water': 'Eau',
                'maintenance': 'Entretien',
                'equipment': 'Matériel',
                'cleaning': 'Nettoyage',
                'other': 'Autres',
              }[r.read<String>('category')]!,
              r.read<int>('amount'),
            ],
        ],
        [
          (
            'Total des dépenses (FCFA)',
            data.fold(0, (sum, r) => sum + r.read<int>('amount'))
          ),
        ],
      );
    case ReportKind.attendance:
      final data = await db.rows(
        '''SELECT a.scanned_at, a.result,
           coalesce(m.first_name || ' ' || m.last_name, v.client_name,
             'Client journalier') AS who
           FROM attendance_logs a
           LEFT JOIN members m ON m.id = a.member_id
           LEFT JOIN daily_visits v ON v.id = a.daily_visit_id
           WHERE a.scanned_at >= ? AND a.scanned_at < ?
           ORDER BY a.scanned_at''',
        seconds,
      );
      final granted =
          data.where((r) => r.read<String>('result') == 'granted').length;
      return report(
        ['Date', 'Personne', 'Résultat'],
        [
          for (final r in data)
            [
              frDateTime(r.read<int>('scanned_at')),
              r.read<String>('who'),
              r.read<String>('result') == 'granted' ? 'Autorisé' : 'Refusé',
            ],
        ],
        [('Accès autorisés', granted), ('Refus', data.length - granted)],
      );
    case ReportKind.members:
      final data = await db.rows(
        '''SELECT member_code, first_name, last_name, phone, is_active
           FROM members WHERE deleted_at IS NULL
           ORDER BY last_name, first_name''',
      );
      return report(
        ['Identifiant', 'Nom', 'Prénom', 'Téléphone', 'Statut'],
        [
          for (final r in data)
            [
              r.read<String>('member_code'),
              r.read<String>('last_name'),
              r.read<String>('first_name'),
              r.read<String>('phone'),
              r.read<int>('is_active') == 1 ? 'Actif' : 'Désactivé',
            ],
        ],
        [('Nombre d\'adhérents', data.length)],
        'Situation au ${frDate(isoDate(DateTime.now()))}',
      );
    case ReportKind.subscriptions:
      final data = await db.rows(
        '''SELECT m.first_name || ' ' || m.last_name AS who, p.name,
           s.price, s.start_date, s.end_date, s.status
           FROM subscriptions s JOIN members m ON m.id = s.member_id
           JOIN subscription_plans p ON p.id = s.plan_id
           WHERE s.start_date < ? AND s.end_date >= ?
           ORDER BY s.end_date''',
        [isoDate(to), isoDate(from)],
      );
      final today = isoDate(DateTime.now());
      return report(
        ['Adhérent', 'Formule', 'Début', 'Fin', 'État', 'Prix'],
        [
          for (final r in data)
            [
              r.read<String>('who'),
              r.read<String>('name'),
              frDate(r.read<String>('start_date')),
              frDate(r.read<String>('end_date')),
              r.read<String>('status') != 'active'
                  ? 'Annulé'
                  : r.read<String>('end_date').compareTo(today) < 0
                      ? 'Expiré'
                      : 'Actif',
              r.read<int>('price'),
            ],
        ],
        [('Nombre d\'abonnements', data.length)],
      );
    case ReportKind.closures:
      final data = await db.rows(
        '''SELECT closed_at, theoretical_cash, counted_cash
           FROM cash_sessions WHERE is_open = 0
           AND closed_at >= ? AND closed_at < ? ORDER BY closed_at''',
        seconds,
      );
      var gap = 0;
      final rows = <List<Object>>[];
      for (final r in data) {
        final expected = r.read<int>('theoretical_cash');
        final counted = r.read<int>('counted_cash');
        gap += counted - expected;
        rows.add([
          frDateTime(r.read<int>('closed_at')),
          expected,
          counted,
          counted - expected,
        ]);
      }
      return report(
        ['Clôture', 'Théorique', 'Compté', 'Écart'],
        rows,
        [('Écart total (FCFA)', gap), ('Nombre de clôtures', data.length)],
      );
  }
}
