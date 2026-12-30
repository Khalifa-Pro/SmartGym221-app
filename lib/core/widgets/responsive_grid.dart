import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Grille à hauteur libre : les cartes grandissent avec le texte, ce qui évite
/// les débordements quand la taille de police du système est augmentée.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.minItemWidth = 220,
    this.spacing = 16,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = math.max(
          1,
          (constraints.maxWidth + spacing) ~/ (minItemWidth + spacing),
        );
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: width.floorToDouble(), child: child),
          ],
        );
      },
    );
  }
}
