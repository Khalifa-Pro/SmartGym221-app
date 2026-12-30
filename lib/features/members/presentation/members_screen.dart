import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/queries.dart';
import '../../../core/services/media.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/paged_list.dart';
import 'member_form.dart';

class MembersScreen extends ConsumerWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folder = ref.watch(appFolderProvider).valueOrNull;
    return PagedList(
      query: membersQuery,
      hint: 'Nom, téléphone ou identifiant',
      header: FilledButton.icon(
        onPressed: () => editMember(context, ref, null),
        icon: const FaIcon(FontAwesomeIcons.userPlus, size: 16),
        label: const Text('Ajouter un adhérent'),
      ),
      itemBuilder: (m) {
        final photo = m.readNullable<String>('photo_path');
        return AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage: folder != null && photo != null
                  ? FileImage(mediaFile(folder, photo))
                  : null,
              child: photo == null
                  ? const FaIcon(FontAwesomeIcons.user, size: 16)
                  : null,
            ),
            title: Text('${m.read<String>('first_name')} '
                '${m.read<String>('last_name')}'),
            subtitle: Text('${m.read<String>('member_code')} · '
                '${m.read<String>('phone')}'
                '${m.read<int>('is_active') == 1 ? '' : ' · désactivé'}'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 14),
            onTap: () => context.go('/admin/adherents/${m.read<int>('id')}'),
          ),
        );
      },
    );
  }
}
