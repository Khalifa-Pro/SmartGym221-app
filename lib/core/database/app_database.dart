import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(include: {'schema.drift'})
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'smartgym'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await customStatement(
            'INSERT INTO payment_methods (name, is_cash) VALUES '
            "('Espèces', 1), ('Wave', 0), ('Orange Money', 0)",
          );
        },
        onUpgrade: (m, from, to) async {
          // Chaque future version ajoutera ici son étape, sans perte de données.
          throw StateError('Migration non définie : $from vers $to');
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          // Empêche REPLACE de contourner les protections contre l'effacement.
          await customStatement('PRAGMA recursive_triggers = ON');
        },
      );
}
