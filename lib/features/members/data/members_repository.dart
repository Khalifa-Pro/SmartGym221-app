import '../../../core/database/app_database.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';

/// Suppression d'un adhérent : il disparaît des listes, ses coordonnées sont
/// effacées et sa carte est révoquée. Ses paiements et passages sont conservés.
Future<void> deleteMember(
    AppDatabase db, int memberId, int userId, String reason) {
  if (reason.trim().isEmpty) throw StateError('Le motif est obligatoire.');
  return db.transaction(() async {
    final label = await db.memberLabel(memberId);
    await db.execute(
      '''UPDATE members SET is_active = 0, deleted_at = ?, phone = '',
         email = NULL, photo_path = NULL WHERE id = ?''',
      [nowSeconds(), memberId],
    );
    await db.execute(
      '''UPDATE membership_cards SET status = 'revoked', revoked_at = ?
         WHERE member_id = ? AND status = 'active' ''',
      [nowSeconds(), memberId],
    );
    await db.execute(
      '''UPDATE subscriptions SET status = 'cancelled', suspended_on = NULL
         WHERE member_id = ? AND status IN ('active', 'suspended')''',
      [memberId],
    );
    await db.audit(userId, 'Adhérent supprimé',
        oldValue: label, reason: reason.trim());
  });
}
