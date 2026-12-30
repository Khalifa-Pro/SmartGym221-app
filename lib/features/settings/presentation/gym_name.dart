import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';

final gymNameProvider = FutureProvider.autoDispose<String>((ref) async {
  ref.watch(dataVersionProvider);
  final rows = await ref
      .watch(databaseProvider)
      .rows('''SELECT gym_name FROM gym_settings WHERE id = 1''');
  return rows.isEmpty ? 'SMARTGYM+221' : rows.first.read<String>('gym_name');
});
