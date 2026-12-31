import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/database/queries.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/paged_list.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';

/// PIN et journal d'audit (lecture seule).
class SecurityScreen extends ConsumerWidget {
  const SecurityScreen({super.key});

  Future<void> _changePin(BuildContext context, WidgetRef ref) async {
    if (!await confirmPin(context, ref) || !context.mounted) return;
    final values = await showFormDialog(
      context,
      title: 'Nouveau PIN (6 chiffres)',
      fields: const [
        Field('pin', 'Nouveau PIN', number: true, secret: true),
        Field('again', 'Confirmer', number: true, secret: true),
      ],
    );
    if (values == null || !context.mounted) return;
    final pin = values['pin']!;
    if (pin.length != 6 || pin != values['again']) {
      showMessage(context, 'Saisissez deux fois le même PIN de 6 chiffres.');
      return;
    }
    final ok = await runSafely(
      context,
      () => ref
          .read(authRepositoryProvider)
          .changePin(ref.read(sessionProvider)!, pin),
    );
    if (!ok || !context.mounted) return;
    refreshData(ref);
    showMessage(context, 'PIN modifié.');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PagedList(
      query: auditQuery,
      hint: 'Rechercher dans le journal',
      header: FilledButton.icon(
        onPressed: () => _changePin(context, ref),
        icon: const FaIcon(FontAwesomeIcons.lock, size: 16),
        label: const Text('Changer le PIN'),
      ),
      itemBuilder: (a) => AppCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          title: Text(a.read<String>('action_name')),
          subtitle: Text([
            frDateTime(a.read<int>('created_at')),
            if (a.readNullable<String>('old_value') case final old?)
              'Avant : $old',
            if (a.readNullable<String>('new_value') case final value?)
              'Après : $value',
            if (a.readNullable<String>('reason') case final reason?)
              'Motif : $reason',
          ].join('\n')),
        ),
      ),
    );
  }
}
