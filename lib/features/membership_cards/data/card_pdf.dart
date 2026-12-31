import 'dart:io';

import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Format carte bancaire (CR80) : 85,6 x 54 mm.
const cardFormat = PdfPageFormat(
    85.6 * PdfPageFormat.mm, 54 * PdfPageFormat.mm,
    marginAll: 0);

/// La police PDF standard ne connaît pas l'apostrophe typographique.
String _safe(String text) => text.replaceAll('’', "'");

/// Recto : le visuel SmartGym. Verso : la salle, l'adhérent et son QR code.
Future<Uint8List> buildCardPdf({
  required String gymName,
  required File? logo,
  required File photo,
  required String memberName,
  required String memberCode,
  required String cardNumber,
  required String token,
}) async {
  final green = PdfColor.fromHex('#24D26D');
  final ink = PdfColor.fromHex('#101414');
  final front = pw.MemoryImage(
      (await rootBundle.load('assets/images/card_front.jpg'))
          .buffer
          .asUint8List());
  final portrait = pw.MemoryImage(await photo.readAsBytes());
  final gymLogo =
      logo == null ? null : pw.MemoryImage(await logo.readAsBytes());

  final document = pw.Document();
  document.addPage(pw.Page(
    pageFormat: cardFormat,
    build: (_) => pw.Container(
      width: cardFormat.width,
      height: cardFormat.height,
      color: ink,
      alignment: pw.Alignment.center,
      child: pw.Image(front, fit: pw.BoxFit.contain),
    ),
  ));
  document.addPage(pw.Page(
    pageFormat: cardFormat,
    build: (_) => pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.stretch,
      children: [
        pw.Container(
          height: 34,
          color: ink,
          padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: pw.Row(
            children: [
              if (gymLogo != null) ...[
                pw.Container(
                  width: 27,
                  height: 27,
                  padding: const pw.EdgeInsets.all(4),
                  decoration: pw.BoxDecoration(
                    color: PdfColors.white,
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: green, width: 1),
                  ),
                  child: pw.Image(gymLogo, fit: pw.BoxFit.contain),
                ),
                pw.SizedBox(width: 8),
              ],
              pw.Expanded(
                child: pw.Text(
                  _safe(gymName),
                  maxLines: 2,
                  style: pw.TextStyle(
                      color: green,
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.Text("CARTE D'ADHÉRENT",
                  style: const pw.TextStyle(
                      color: PdfColors.white, fontSize: 6)),
            ],
          ),
        ),
        pw.Container(height: 3, color: green),
        pw.Expanded(
          child: pw.Padding(
            padding: const pw.EdgeInsets.all(8),
            child: pw.Row(
              children: [
                pw.SizedBox(
                  width: 58,
                  height: 74,
                  child: pw.ClipRRect(
                    horizontalRadius: 5,
                    verticalRadius: 5,
                    child: pw.Image(portrait, fit: pw.BoxFit.cover),
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Expanded(
                  child: pw.Column(
                    mainAxisAlignment: pw.MainAxisAlignment.center,
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        _safe(memberName),
                        maxLines: 3,
                        style: pw.TextStyle(
                            fontSize: 10, fontWeight: pw.FontWeight.bold),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(memberCode,
                          style: const pw.TextStyle(fontSize: 7)),
                      pw.Text('Carte $cardNumber',
                          style: const pw.TextStyle(fontSize: 7)),
                    ],
                  ),
                ),
                pw.SizedBox(width: 6),
                pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: token,
                  width: 76,
                  height: 76,
                ),
              ],
            ),
          ),
        ),
        pw.Container(
          height: 17,
          color: ink,
          alignment: pw.Alignment.center,
          child: pw.Text('Présentez votre carte pour pointer',
              style:
                  const pw.TextStyle(color: PdfColors.white, fontSize: 7)),
        ),
      ],
    ),
  ));
  return document.save();
}
