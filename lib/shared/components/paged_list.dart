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
    // Après une suppression, la page affichée peut ne plus exister.
    if (result.hasValue && _page >= pages) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _page = pages - 1);
      });
    }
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
            _Pager(
              page: _page,
              pages: pages,
              total: data.total,
              onPage: (page) => setState(() => _page = page),
            ),
          ],
        ],
      ),
    );
  }
}

class _Pager extends StatelessWidget {
  const _Pager({
    required this.page,
    required this.pages,
    required this.total,
    required this.onPage,
  });

  final int page;
  final int pages;
  final int total;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    if (pages <= 1) return const SizedBox.shrink();
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        IconButton(
          tooltip: 'Page précédente',
          icon: const FaIcon(FontAwesomeIcons.chevronLeft, size: 16),
          onPressed: page > 0 ? () => onPage(page - 1) : null,
        ),
        Text('Page ${page + 1} sur $pages ($total)'),
        IconButton(
          tooltip: 'Page suivante',
          icon: const FaIcon(FontAwesomeIcons.chevronRight, size: 16),
          onPressed: page + 1 < pages ? () => onPage(page + 1) : null,
        ),
      ],
    );
  }
}

/// Pagination d'une liste déjà chargée, placée dans un écran qui défile.
class PagedColumn<T> extends StatefulWidget {
  const PagedColumn({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.empty,
  });

  final List<T> items;
  final Widget Function(T item) itemBuilder;
  final String? empty;

  @override
  State<PagedColumn<T>> createState() => _PagedColumnState<T>();
}

class _PagedColumnState<T> extends State<PagedColumn<T>> {
  var _page = 0;

  @override
  Widget build(BuildContext context) {
    final total = widget.items.length;
    final pages = total == 0 ? 1 : (total + _pageSize - 1) ~/ _pageSize;
    final page = _page.clamp(0, pages - 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (total == 0 && widget.empty != null) Text(widget.empty!),
        for (final item
            in widget.items.skip(page * _pageSize).take(_pageSize))
          widget.itemBuilder(item),
        _Pager(
          page: page,
          pages: pages,
          total: total,
          onPage: (value) => setState(() => _page = value),
        ),
      ],
    );
  }
}
