import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../app/theme/app_colors.dart';

class Brand extends StatelessWidget {
  const Brand({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppLogo(size: 40),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            'SMARTGYM+221',
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
          ),
        ),
      ],
    );
  }
}

/// Logo de l'application : remplacez assets/images/logo.png par votre image.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => FaIcon(
        FontAwesomeIcons.dumbbell,
        size: size * 0.6,
        color: AppColors.green,
      ),
    );
  }
}
