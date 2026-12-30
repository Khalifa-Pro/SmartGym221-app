import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/security/secrets.dart';
import '../../../core/utils/format.dart';
import '../../../shared/components/ui.dart';

/// Création (member == null) ou modification d'une fiche.
Future<void> editMember(
    BuildContext context, WidgetRef ref, QueryRow? member) async {
  final values = await showFormDialog(
    context,
    title: member == null ? 'Nouvel adhérent' : 'Modifier la fiche',
    fields: [
      Field('first', 'Prénom',
          initial: member?.read<String>('first_name') ?? ''),
      Field('last', 'Nom', initial: member?.read<String>('last_name') ?? ''),
      Field('phone', 'Téléphone',
          initial: member?.read<String>('phone') ?? ''),
      Field('email', 'E-mail (facultatif)',
          required: false,
          initial: member?.readNullable<String>('email') ?? ''),
    ],
  );
  if (values == null || !context.mounted) return;
  final db = ref.read(databaseProvider);
  final args = <Object?>[
    values['first'],
    values['last'],
    values['phone'],
    values['email']!.isEmpty ? null : values['email'],
  ];
  final ok = await runSafely(context, () async {
    if (member != null) {
      await db.execute(
        '''UPDATE members SET first_name = ?, last_name = ?, phone = ?,
           email = ? WHERE id = ?''',
        [...args, member.read<int>('id')],
      );
      return;
    }
    await db.transaction(() async {
      final id = await db.insert(
        '''INSERT INTO members (first_name, last_name, phone, email,
           member_code, registered_at) VALUES (?, ?, ?, ?, ?, ?)''',
        [...args, randomHex(8), nowSeconds()],
      );
      await db.execute(
        '''UPDATE members SET member_code = ? WHERE id = ?''',
        ['ADH-${id.toString().padLeft(5, '0')}', id],
      );
    });
  });
  if (ok) refreshData(ref);
}
