import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../utils/format.dart';
import 'app_database.dart';

List<Variable<Object>> _variables(List<Object?> args) =>
    [for (final value in args) Variable<Object>(value)];

extension Sql on AppDatabase {
  Future<List<QueryRow>> rows(String sql, [List<Object?> args = const []]) =>
      customSelect(sql, variables: _variables(args)).get();

  Future<int> insert(String sql, List<Object?> args) =>
      customInsert(sql, variables: _variables(args));

  Future<int> execute(String sql, List<Object?> args) =>
      customUpdate(sql, variables: _variables(args));

  Future<void> audit(int? userId, String action,
      {String? oldValue, String? newValue}) async {
    await insert(
      '''INSERT INTO audit_logs
         (user_id, action_name, old_value, new_value, created_at)
         VALUES (?, ?, ?, ?, ?)''',
      [userId, action, oldValue, newValue, nowSeconds()],
    );
  }
}

/// Incrémenté après chaque écriture pour recharger les écrans affichés.
final dataVersionProvider = StateProvider<int>((ref) => 0);

void refreshData(WidgetRef ref) =>
    ref.read(dataVersionProvider.notifier).state++;
