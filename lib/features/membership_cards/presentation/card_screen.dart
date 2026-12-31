import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../shared/components/shareable_document.dart';
import '../../../shared/components/ui.dart';
import '../../settings/presentation/gym_name.dart';
import '../data/card_pdf.dart';

/// Carte virtuelle. Le QR code ne contient qu'un jeton aléatoire.
class CardScreen extends ConsumerWidget {
  const CardScreen({
    super.key,
    required this.memberName,
    required this.memberCode,
    required this.cardNumber,
    required this.token,
    required this.photo,
  });

  final File photo;

  final String memberName;
  final String memberCode;
  final String cardNumber;
  final String token;

  Future<Uint8List> _pdf(Gym gym) => buildCardPdf(
        gymName: gym.name,
        logo: gym.logo,
        photo: photo,
        memberName: memberName,
        memberCode: memberCode,
        cardNumber: cardNumber,
        token: token,
      );

  Future<void> _sharePdf(BuildContext context, Gym gym) =>
      runSafely(context, () async {
        final folder = await getTemporaryDirectory();
        final file = File('${folder.path}/carte-$cardNumber.pdf');
        await file.writeAsBytes(await _pdf(gym), flush: true);
        await Share.shareXFiles([XFile(file.path)],
            text: "Carte d'adhérent $memberName");
      });

  Future<void> _printPdf(BuildContext context, Gym gym) =>
      runSafely(context, () async {
        final bytes = await _pdf(gym);
        await Printing.layoutPdf(
          name: 'carte-$cardNumber',
          format: cardFormat,
          onLayout: (_) async => bytes,
        );
      });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView<Gym>(
      value: ref.watch(gymProvider),
      builder: (gym) => ShareableDocument(
        title: "Carte d'adhérent",
        fileName: 'carte-$cardNumber',
        actions: [
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _sharePdf(context, gym),
            icon: const FaIcon(FontAwesomeIcons.filePdf, size: 18),
            label: const Text('Envoyer la carte PDF recto verso'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _printPdf(context, gym),
            icon: const FaIcon(FontAwesomeIcons.print, size: 18),
            label: const Text('Imprimer ou enregistrer le PDF'),
          ),
        ],
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DocumentHeader(gym: gym, subtitle: "Carte d'adhérent"),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(photo,
                  width: 120, height: 140, fit: BoxFit.cover),
            ),
            const SizedBox(height: 8),
            Text(memberName,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            QrImageView(data: token, size: 210),
            const SizedBox(height: 12),
            Text(memberCode),
            Text('Carte $cardNumber'),
          ],
        ),
      ),
    );
  }
}
