import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import 'member_form.dart';

final _searchProvider = StateProvider.autoDispose((ref) => '');
final _limitProvider = StateProvider.autoDispose((ref) => 30);

final _membersProvider = FutureProvider.autoDispose<List<QueryRow>>((ref) {
  ref.watch(dataVersionProvider);
  final like = '%${ref.watch(_searchProvider).trim()}%';
  return ref.watch(databaseProvider).rows(
    '''SELECT id, member_code, first_name, last_name, phone, is_active
       FROM members
       WHERE first_name || ' ' || last_name LIKE ? OR phone LIKE ?
         OR member_code LIKE ?
       ORDER BY last_name, first_name LIMIT ?''',
    [like, like, like, ref.watch(_limitProvider)],
  );
});

class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final members = ref.watch(_membersProvider);
    final limit = ref.watch(_limitProvider);
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Rechercher par nom, téléphone ou identifiant',
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => ref.read(_searchProvider.notifier).state = v,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => editMember(context, ref, null),
            icon: const FaIcon(FontAwesomeIcons.userPlus, size: 16),
            label: const Text('Ajouter un adhérent'),
          ),
          const SizedBox(height: 16),
          // Pas de spinner pendant la frappe : la liste précédente reste.
          if (members.valueOrNull case final list?) ...[
            if (list.isEmpty)
              const Text('Aucun adhérent.', textAlign: TextAlign.center),
            for (final m in list)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: AppCard(
                  padding: EdgeInsets.zero,
                  child: ListTile(
                    leading: const FaIcon(FontAwesomeIcons.user, size: 18),
                    title: Text('${m.read<String>('first_name')} '
                        '${m.read<String>('last_name')}'),
                    subtitle: Text('${m.read<String>('member_code')} · '
                        '${m.read<String>('phone')}'
                        '${m.read<int>('is_active') == 1 ? '' : ' · désactivé'}'),
                    trailing:
                        const FaIcon(FontAwesomeIcons.chevronRight, size: 14),
                    onTap: () =>
                        context.go('/admin/adherents/${m.read<int>('id')}'),
                  ),
                ),
              ),
            if (list.length == limit)
              TextButton(
                onPressed: () =>
                    ref.read(_limitProvider.notifier).state += 30,
                child: const Text('Voir plus'),
              ),
          ] else
            AsyncView(
                value: members, builder: (_) => const SizedBox.shrink()),
        ],
      ),
    );
  }
}
