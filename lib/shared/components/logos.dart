import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_colors.dart';
import '../../core/services/media.dart';

/// Logo de la salle dans un cercle, sans rogner les coins de l'image.
class CircleLogo extends StatelessWidget {
  const CircleLogo({super.key, required this.file, required this.size});

  final File file;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.14),
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.green, width: size * 0.035),
      ),
      child: Image.file(file, fit: BoxFit.contain),
    );
  }
}

/// Logo rond d'un moyen de paiement : la photo choisie, sinon l'image
/// fournie avec l'application.
class MethodLogo extends ConsumerWidget {
  const MethodLogo(
      {super.key, required this.name, required this.logo, this.size = 40});

  final String name;

  /// Nom du fichier de la photo choisie, ou `null`.
  final String? logo;
  final double size;

  String get _asset {
    final key = switch (name.trim().toLowerCase()) {
      'espèces' => 'cash',
      'wave' => 'wave',
      'orange money' => 'om',
      _ => 'other',
    };
    return 'assets/images/pay_$key.png';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final folder = ref.watch(appFolderProvider).valueOrNull;
    final ImageProvider image = folder != null && logo != null
        ? FileImage(mediaFile(folder, logo!))
        : AssetImage(_asset);
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
          color: AppColors.white, shape: BoxShape.circle),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black26),
      ),
      child: Image(
        image: image,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Image.asset('assets/images/pay_other.png', fit: BoxFit.cover),
      ),
    );
  }
}
