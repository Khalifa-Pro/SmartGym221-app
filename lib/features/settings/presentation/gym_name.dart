import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/media.dart';

typedef Gym = ({String name, String? phone, File? logo});

/// Identité de la salle, reprise sur les cartes, reçus et rapports.
final gymProvider = FutureProvider.autoDispose<Gym>((ref) async {
  ref.watch(dataVersionProvider);
  final rows = await ref.watch(databaseProvider).rows(
      '''SELECT gym_name, phone, logo_path FROM gym_settings WHERE id = 1''');
  if (rows.isEmpty) return (name: 'SMARTGYM+221', phone: null, logo: null);
  final logo = rows.first.readNullable<String>('logo_path');
  File? file;
  if (logo != null) {
    file = mediaFile(await ref.watch(appFolderProvider.future), logo);
    if (!await file.exists()) file = null;
  }
  return (
    name: rows.first.read<String>('gym_name'),
    phone: rows.first.readNullable<String>('phone'),
    logo: file,
  );
});
