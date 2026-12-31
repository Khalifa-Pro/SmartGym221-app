/// Requête d'une liste paginée avec recherche.
class PageQuery {
  const PageQuery(this.select, this.from, this.search, this.orderBy);

  final String select;
  final String from;

  /// Colonnes comparées au texte saisi.
  final List<String> search;
  final String orderBy;

  String get _where =>
      'WHERE ${search.map((column) => '$column LIKE ?').join(' OR ')}';

  String get countSql => 'SELECT count(*) AS n FROM $from $_where';

  String get pageSql =>
      'SELECT $select FROM $from $_where ORDER BY $orderBy LIMIT ? OFFSET ?';
}

const membersQuery = PageQuery(
  '''id, member_code, first_name, last_name, phone, is_active, photo_path''',
  '''(SELECT * FROM members WHERE deleted_at IS NULL) m''',
  [
    '''first_name || ' ' || last_name''',
    '''last_name || ' ' || first_name''',
    '''phone''',
    '''member_code''',
  ],
  '''last_name, first_name''',
);

const paymentsQuery = PageQuery(
  '''p.id, p.transaction_number, p.kind, p.purpose, p.amount, p.created_at,
     m.name AS method, m.logo_path AS method_logo,
     (SELECT v.id FROM daily_visits v WHERE v.payment_id = p.id) AS visit_id,
     coalesce(a.first_name || ' ' || a.last_name, '') AS member''',
  '''payments p JOIN payment_methods m ON m.id = p.method_id
     LEFT JOIN members a ON a.id = p.member_id''',
  [
    '''p.transaction_number''',
    '''coalesce(a.first_name || ' ' || a.last_name, '')''',
    '''m.name''',
  ],
  '''p.created_at DESC, p.id DESC''',
);

const expensesQuery = PageQuery(
  '''id, label, amount, category, spent_on, cancelled_at, attachment_path''',
  '''expenses''',
  ['''label''', '''coalesce(note, '')''', '''spent_on'''],
  '''spent_on DESC, id DESC''',
);

const auditQuery = PageQuery(
  '''action_name, old_value, new_value, reason, created_at''',
  '''audit_logs''',
  [
    '''action_name''',
    '''coalesce(new_value, '')''',
    '''coalesce(old_value, '')''',
    '''coalesce(reason, '')''',
  ],
  '''id DESC''',
);

const closuresQuery = PageQuery(
  '''s.id, s.closed_at, s.theoretical_cash, s.counted_cash, u.full_name''',
  '''(SELECT * FROM cash_sessions WHERE is_open = 0) s
     JOIN users u ON u.id = s.closed_by''',
  ['''u.full_name''', '''date(s.closed_at, 'unixepoch')'''],
  '''s.closed_at DESC''',
);

const expiriesQuery = PageQuery(
  '''id, first_name, last_name, phone, last_end''',
  '''(SELECT m.id, m.first_name, m.last_name, m.phone,
       max(s.end_date) AS last_end
     FROM subscriptions s JOIN members m ON m.id = s.member_id
     WHERE s.status = 'active' AND m.is_active = 1 GROUP BY m.id
     HAVING max(s.end_date) <= date('now', '+7 days')) d''',
  ['''first_name || ' ' || last_name''', '''phone'''],
  '''last_end DESC''',
);
