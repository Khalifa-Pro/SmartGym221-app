import 'package:drift/drift.dart' show QueryRow;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/database/database_provider.dart';
import '../../core/database/queries.dart';
import '../../core/database/sql.dart';
import '../../core/widgets/app_page.dart';
import 'ui.dart';

const _pageSize = 15;

typedef _Key = ({PageQuery query, String text, int page});

final _pageProvider = FutureProvider.autoDispose
    .family<({List<QueryRow> rows, int total}), _Key>((ref, key) async {
  ref.watch(dataVersionProvider);
  final db = ref.watch(databaseProvider);
  final like = '%${key.text}%';
  final args = <Object?>[for (final _ in key.query.search) like];
  final total =
      (await db.rows(key.query.countSql, args)).single.read<int>('n');
  return (
    rows: await db.rows(
        key.query.pageSql, [...args, _pageSize, key.page * _pageSize]),
    total: total,
  );
});

/// Liste avec recherche instantanée et pagination.
class PagedList extends ConsumerStatefulWidget {
  const PagedList({
    super.key,
    required this.query,
    required this.hint,
    required this.itemBuilder,
    this.header,
  });

  final PageQuery query;
  final String hint;
  final Widget Function(QueryRow row) itemBuilder;
  final Widget? header;

  @override
  ConsumerState<PagedList> createState() => _PagedListState();
}

class _PagedListState extends ConsumerState<PagedList> {
  var _text = '';
  var _page = 0;
  ({List<QueryRow> rows, int total})? _last;

  @override
  Widget build(BuildContext context) {
    final result = ref.watch(
        _pageProvider((query: widget.query, text: _text, page: _page)));
    // Les résultats précédents restent affichés pendant la saisie.
    final data = _last = result.valueOrNull ?? _last;
    final pages = data == null || data.total == 0
        ? 1
        : (data.total + _pageSize - 1) ~/ _pageSize;
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.header != null) ...[
            widget.header!,
            const SizedBox(height: 12),
          ],
          TextField(
            decoration: InputDecoration(
              hintText: widget.hint,
              prefixIcon: const Padding(
                padding: EdgeInsets.all(14),
                child: FaIcon(FontAwesomeIcons.magnifyingGlass, size: 16),
              ),
              border: const OutlineInputBorder(),
            ),
            onChanged: (value) {
              userActivity.value++;
              setState(() {
                _text = value.trim();
                _page = 0;
              });
            },
          ),
          const SizedBox(height: 16),
          if (result.hasError)
            Text('Erreur : ${result.error}')
          else if (data == null)
            const Center(child: CircularProgressIndicator())
          else ...[
            if (data.total == 0)
              const Text('Aucun résultat.', textAlign: TextAlign.center),
            for (final row in data.rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: widget.itemBuilder(row),
              ),
            if (pages > 1)
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  IconButton(
                    tooltip: 'Page précédente',
                    icon:
                        const FaIcon(FontAwesomeIcons.chevronLeft, size: 16),
                    onPressed:
                        _page > 0 ? () => setState(() => _page--) : null,
                  ),
                  Text('Page ${_page + 1} sur $pages (${data.total})'),
                  IconButton(
                    tooltip: 'Page suivante',
                    icon:
                        const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
                    onPressed: _page + 1 < pages
                        ? () => setState(() => _page++)
                        : null,
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }
}
