import '../../../core/database/app_database.dart';
import '../../../core/database/sql.dart';
import '../../../core/security/secrets.dart';
import '../../../core/utils/format.dart';

class AuthRepository {
  const AuthRepository(this.db);

  final AppDatabase db;

  Future<bool> hasUser() async => (await db.rows(
        '''SELECT id FROM users WHERE is_active = 1 LIMIT 1''',
      ))
          .isNotEmpty;

  Future<int> firstUserId() async => (await db.rows(
        '''SELECT id FROM users WHERE is_active = 1 ORDER BY id LIMIT 1''',
      ))
          .first
          .read<int>('id');

  /// Première configuration de la tablette.
  Future<int> setup(String gymName, String manager, String pin) async {
    final salt = randomHex(16);
    final hash = await hashPin(pin, salt);
    return db.transaction(() async {
      if (await hasUser()) throw StateError('Application déjà configurée');
      await db.insert(
        '''INSERT INTO gym_settings (id, gym_name) VALUES (1, ?)''',
        [gymName],
      );
      return db.insert(
        '''INSERT INTO users (full_name, pin_hash, pin_salt, created_at)
           VALUES (?, ?, ?, ?)''',
        [manager, hash, salt, nowSeconds()],
      );
    });
  }

  /// Renvoie `null` si le PIN est bon, sinon le message à afficher.
  Future<String?> checkPin(int userId, String pin) async {
    final user = (await db.rows(
      '''SELECT pin_hash, pin_salt, failed_attempts, locked_until
         FROM users WHERE id = ?''',
      [userId],
    ))
        .first;
    final lockedUntil = user.readNullable<int>('locked_until');
    if (lockedUntil != null && lockedUntil > nowSeconds()) {
      return 'Trop de tentatives. Réessayez dans une minute.';
    }
    final hash = await hashPin(pin, user.read<String>('pin_salt'));
    if (hash == user.read<String>('pin_hash')) {
      await db.execute(
        '''UPDATE users SET failed_attempts = 0, locked_until = NULL
           WHERE id = ?''',
        [userId],
      );
      return null;
    }
    final attempts = user.read<int>('failed_attempts') + 1;
    final lock = attempts >= 5;
    await db.execute(
      '''UPDATE users SET failed_attempts = ?, locked_until = ?
         WHERE id = ?''',
      [lock ? 0 : attempts, lock ? nowSeconds() + 60 : null, userId],
    );
    if (lock) await db.audit(userId, 'PIN bloqué après 5 échecs');
    return 'PIN incorrect.';
  }

  Future<void> changePin(int userId, String pin) async {
    final salt = randomHex(16);
    await db.execute(
      '''UPDATE users SET pin_hash = ?, pin_salt = ? WHERE id = ?''',
      [await hashPin(pin, salt), salt, userId],
    );
    await db.audit(userId, 'Changement du PIN');
  }
}
