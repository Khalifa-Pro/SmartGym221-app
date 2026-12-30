import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../shared/components/shareable_document.dart';
import '../../../shared/components/ui.dart';
import '../../settings/presentation/gym_name.dart';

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView<Gym>(
      value: ref.watch(gymProvider),
      builder: (gym) => ShareableDocument(
        title: "Carte d'adhérent",
        fileName: 'carte-$cardNumber',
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
