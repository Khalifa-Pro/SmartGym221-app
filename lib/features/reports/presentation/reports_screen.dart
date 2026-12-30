import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_page.dart';
import '../../../shared/components/ui.dart';
import '../../authentication/presentation/session.dart';
import '../../settings/presentation/gym_name.dart';
import '../data/report_builder.dart';
import '../data/report_export.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  var _kind = ReportKind.activity;
  var _period = ReportPeriod.day;
  var _date = DateTime.now();
  var _busy = false;

  Future<void> _export({required bool pdf}) async {
    setState(() => _busy = true);
    await runSafely(context, () async {
      final db = ref.read(databaseProvider);
      final report = await buildReport(db, _kind, _period, _date);
      final gym = await ref.read(gymProvider.future);
      final manager = (await db.rows(
        '''SELECT full_name FROM users WHERE id = ?''',
        [ref.read(sessionProvider)],
      ))
          .single
          .read<String>('full_name');
      final identity = (gym: gym.name, manager: manager, logo: gym.logo);
      final file = pdf
          ? await exportPdf(report, identity)
          : await exportXlsx(report, identity);
      await Share.shareXFiles([XFile(file.path)], text: report.title);
    });
    if (mounted) setState(() => _busy = false);
  }

  Widget _choices<T>(
      List<T> values, T selected, String Function(T) label, ValueChanged<T> on) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final v in values)
          ChoiceChip(
            label: Text(label(v)),
            selected: v == selected,
            onSelected: (_) => setState(() => on(v)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = Theme.of(context).textTheme.titleMedium;
    return AppPage(
      maxWidth: 640,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Type de rapport', style: title),
          const SizedBox(height: 8),
          _choices(
              ReportKind.values, _kind, (k) => k.label, (k) => _kind = k),
          const SizedBox(height: 20),
          Text('Période', style: title),
          const SizedBox(height: 8),
          _choices(ReportPeriod.values, _period, (p) => p.label,
              (p) => _period = p),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const FaIcon(FontAwesomeIcons.calendarDays, size: 16),
            label: Text('Date de référence : ${frDate(isoDate(_date))}'),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _date,
                firstDate: DateTime(2024),
                lastDate: DateTime.now(),
              );
              if (picked != null) setState(() => _date = picked);
            },
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _busy ? null : () => _export(pdf: true),
            icon: const FaIcon(FontAwesomeIcons.filePdf, size: 17),
            label: const Text('Générer et partager en PDF'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _busy ? null : () => _export(pdf: false),
            icon: const FaIcon(FontAwesomeIcons.fileExcel, size: 17),
            label: const Text('Générer et partager en Excel'),
          ),
        ],
      ),
    );
  }
}
