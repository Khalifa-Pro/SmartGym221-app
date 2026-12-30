import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../core/database/queries.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_card.dart';
import '../../../shared/components/paged_list.dart';

/// Abonnements expirés ou qui se terminent dans les 7 jours.
class ExpiriesScreen extends StatelessWidget {
  const ExpiriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final today = isoDate(DateTime.now());
    return PagedList(
      query: expiriesQuery,
      hint: 'Nom ou téléphone',
      itemBuilder: (m) {
        final end = m.read<String>('last_end');
        final expired = end.compareTo(today) < 0;
        return AppCard(
          padding: EdgeInsets.zero,
          child: ListTile(
            leading: FaIcon(
              expired
                  ? FontAwesomeIcons.triangleExclamation
                  : FontAwesomeIcons.hourglassHalf,
              size: 18,
              color: expired ? Theme.of(context).colorScheme.error : null,
            ),
            title: Text('${m.read<String>('first_name')} '
                '${m.read<String>('last_name')}'),
            subtitle: Text('${expired ? 'Expiré depuis le' : 'Expire le'} '
                '${frDate(end)} · ${m.read<String>('phone')}'),
            trailing: const FaIcon(FontAwesomeIcons.chevronRight, size: 14),
            onTap: () => context.go('/admin/adherents/${m.read<int>('id')}'),
          ),
        );
      },
    );
  }
}
