import '../../../core/database/app_database.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../domain/access_rules.dart';

typedef Scan = ({AccessResult result, String? name, String? validUntil});

class AccessRepository {
  const AccessRepository(this.db);

  final AppDatabase db;

  Future<Scan> scan(String token, {required String deviceId}) {
    return db.transaction(() async {
      final today = isoDate(DateTime.now());
      final found = await db.rows(
        '''SELECT c.id AS card_id, c.status, m.id AS member_id,
           m.first_name, m.last_name, m.is_active,
           (SELECT max(end_date) FROM subscriptions s
             WHERE s.member_id = m.id AND s.status = 'active'
             AND s.start_date <= ? AND s.end_date >= ?) AS valid_until
           FROM membership_cards c JOIN members m ON m.id = c.member_id
           WHERE c.token = ?''',
        [today, today, token],
      );
      final card = found.isEmpty ? null : found.first;
      final validUntil = card?.readNullable<String>('valid_until');
      final result = evaluateAccess(
        cardExists: card != null,
        cardActive: card?.read<String>('status') == 'active',
        memberActive: card?.read<int>('is_active') == 1,
        hasValidSubscription: validUntil != null,
      );
      final cardId = card?.read<int>('card_id');
      // Un second scan dans la minute ne crée pas une nouvelle présence.
      final repeated = cardId != null &&
          (await db.rows(
            '''SELECT id FROM attendance_logs
               WHERE card_id = ? AND result = ? AND scanned_at > ?''',
            [cardId, result.code, nowSeconds() - 60],
          ))
              .isNotEmpty;
      if (!repeated) {
        await db.insert(
          '''INSERT INTO attendance_logs
             (member_id, card_id, result, device_id, scanned_at)
             VALUES (?, ?, ?, ?, ?)''',
          [
            card?.read<int>('member_id'),
            cardId,
            result.code,
            deviceId,
            nowSeconds(),
          ],
        );
      }
      return (
        result: result,
        name: card == null
            ? null
            : '${card.read<String>('first_name')} '
                '${card.read<String>('last_name')}',
        validUntil: validUntil,
      );
    });
  }
}
