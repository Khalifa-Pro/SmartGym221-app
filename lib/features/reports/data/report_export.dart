import 'dart:io';
import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/utils/format.dart';
import 'report_builder.dart';

typedef ReportIdentity = ({String gym, String manager, File? logo});

List<String> _header(Report r, ReportIdentity id) => [
      id.gym,
      r.title,
      r.period,
      'Généré le ${frDateTime(nowSeconds())} par ${id.manager}',
    ];

Future<File> _save(String extension, List<int> bytes) async {
  final folder = await getTemporaryDirectory();
  final file = File('${folder.path}/rapport-${nowSeconds()}.$extension');
  return file.writeAsBytes(bytes, flush: true);
}

Future<File> exportPdf(Report r, ReportIdentity id) async {
  final logo = id.logo == null
      ? null
      : pw.MemoryImage(Uint8List.fromList(await id.logo!.readAsBytes()));
  final green = PdfColor.fromHex('#24D26D');
  final document = pw.Document()
    ..addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        maxPages: 1000,
        build: (_) => [
          if (logo != null) pw.Image(logo, height: 60),
          for (final line in _header(r, id)) pw.Text(line),
          pw.SizedBox(height: 12),
          for (final (label, value) in r.totals)
            pw.Text('$label : $value',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 12),
          if (r.rows.isEmpty)
            pw.Text('Aucune donnée sur la période.')
          else
            pw.TableHelper.fromTextArray(
              headers: r.headers,
              data: [
                for (final row in r.rows) [for (final c in row) '$c'],
              ],
              headerDecoration: pw.BoxDecoration(color: green),
              cellStyle: const pw.TextStyle(fontSize: 9),
              headerStyle:
                  pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            ),
        ],
      ),
    );
  return _save('pdf', await document.save());
}

/// Le logo n'est pas inséré dans le classeur : la bibliothèque ne le permet
/// pas.
Future<File> exportXlsx(Report r, ReportIdentity id) async {
  final excel = Excel.createExcel();
  final sheet = excel[excel.getDefaultSheet()!];
  CellValue cell(Object value) =>
      value is int ? IntCellValue(value) : TextCellValue('$value');
  for (final line in _header(r, id)) {
    sheet.appendRow([cell(line)]);
  }
  for (final (label, value) in r.totals) {
    sheet.appendRow([cell(label), cell(value)]);
  }
  sheet.appendRow([cell('')]);
  sheet.appendRow([for (final h in r.headers) cell(h)]);
  for (final row in r.rows) {
    sheet.appendRow([for (final c in row) cell(c)]);
  }
  return _save('xlsx', excel.encode()!);
}
