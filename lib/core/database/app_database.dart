import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

const databaseSchemaVersion = 5;

/// Motif d'une restauration appliquée à ce démarrage, à journaliser.
String? _restoreReason;

/// Même emplacement qu'auparavant. Une restauration en attente est appliquée
/// avant l'ouverture, après copie de la base actuelle.
QueryExecutor _open() => LazyDatabase(() async {
      final folder = (await getApplicationDocumentsDirectory()).path;
      final file = File('$folder/smartgym.sqlite');
      final pending = File('$folder/restore.sqlite');
      if (await pending.exists()) {
        if (await file.exists()) {
          await file.copy('$folder/smartgym.avant-restauration.sqlite');
        }
        for (final suffix in ['-wal', '-shm', '-journal']) {
          final extra = File('${file.path}$suffix');
          if (await extra.exists()) await extra.delete();
        }
        await pending.rename(file.path);
        final note = File('$folder/restore.reason');
        _restoreReason = await note.exists()
            ? await note.readAsString()
            : 'Non précisé';
        if (await note.exists()) await note.delete();
      }
      return NativeDatabase.createInBackground(file);
    });

/// Version 2 : chaque paiement et dépense rejoint la caisse ouverte, créée au
/// besoin.
const _openSession = """
  INSERT INTO cash_sessions (opened_at, opened_by)
  SELECT CAST(strftime('%s', 'now') AS INTEGER), id FROM users
  WHERE NOT EXISTS (SELECT 1 FROM cash_sessions WHERE is_open = 1)
  ORDER BY id LIMIT 1;""";

const cashTriggers = [
  """
  CREATE TRIGGER payments_to_cash AFTER INSERT ON payments
  BEGIN
  $_openSession
  INSERT INTO cash_transactions (session_id, payment_id)
  SELECT id, NEW.id FROM cash_sessions WHERE is_open = 1;
  END""",
  """
  CREATE TRIGGER expenses_to_cash AFTER INSERT ON expenses
  BEGIN
  $_openSession
  INSERT INTO cash_transactions (session_id, expense_id)
  SELECT id, NEW.id FROM cash_sessions WHERE is_open = 1;
  END""",
];

@DriftDatabase(include: {'schema.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _open());

  @override
  int get schemaVersion => databaseSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
            'INSERT INTO payment_methods (name, is_cash) VALUES '
            "('Espèces', 1), ('Wave', 0), ('Orange Money', 0)",
          );
          for (final trigger in cashTriggers) {
            await customStatement(trigger);
          }
        },
        onUpgrade: (m, from, to) async {
          if (from < 1 || to != 5) {
            throw StateError('Migration non définie : $from vers $to');
          }
          if (from < 2) {
            for (final trigger in cashTriggers) {
              await customStatement(trigger);
            }
            await customStatement('UPDATE gym_settings SET '
                'lock_after_seconds = 300 WHERE lock_after_seconds = 120');
          }
          if (from < 3) {
            await customStatement(
                'ALTER TABLE subscriptions ADD COLUMN suspended_on TEXT');
          }
          if (from < 4) {
            await customStatement(
                'ALTER TABLE members ADD COLUMN deleted_at INTEGER');
            await customStatement(
                'CREATE TRIGGER members_no_delete BEFORE DELETE ON members '
                "BEGIN SELECT RAISE(ABORT, 'history_is_preserved'); END");
          }
          await customStatement(
              'ALTER TABLE payment_methods ADD COLUMN logo_path TEXT');
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          // Empêche REPLACE de contourner les protections contre l'effacement.
          await customStatement('PRAGMA recursive_triggers = ON');
          final reason = _restoreReason;
          if (reason != null) {
            _restoreReason = null;
            await customStatement(
              'INSERT INTO audit_logs (action_name, reason, created_at) '
              "VALUES ('Restauration appliquée', ?, "
              "CAST(strftime('%s', 'now') AS INTEGER))",
              [reason],
            );
          }
        },
      );
}
