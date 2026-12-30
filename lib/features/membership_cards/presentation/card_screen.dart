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
  });

  final String memberName;
  final String memberCode;
  final String cardNumber;
  final String token;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncView<String>(
      value: ref.watch(gymNameProvider),
      builder: (gym) => ShareableDocument(
        title: "Carte d'adhérent",
        fileName: 'carte-$cardNumber',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DocumentHeader(gymName: gym, subtitle: "Carte d'adhérent"),
            const SizedBox(height: 16),
            Text(memberName,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            QrImageView(data: token, size: 230),
            const SizedBox(height: 12),
            Text(memberCode),
            Text('Carte $cardNumber'),
          ],
        ),
      ),
    );
  }
}
