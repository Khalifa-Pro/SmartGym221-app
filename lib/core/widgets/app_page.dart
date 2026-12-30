import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'breakpoints.dart';

/// Conteneur unique des pages : il gère le défilement, les marges et la
/// largeur maximale. Ne pas placer d'`Expanded` vertical dans [child].
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.child,
    this.maxWidth = 1100,
    this.centered = false,
  });

  final Widget child;
  final double maxWidth;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final padding =
              constraints.maxWidth < Breakpoints.tablet ? 16.0 : 28.0;
          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.all(padding),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: math.max(0, constraints.maxHeight - 2 * padding),
              ),
              child: Align(
                alignment: centered ? Alignment.center : Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxWidth),
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
