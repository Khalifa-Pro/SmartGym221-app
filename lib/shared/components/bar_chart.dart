import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/widgets/app_card.dart';

typedef BarSeries = ({String name, Color color, List<int> values});

/// Histogramme simple : la largeur des barres suit celle de l'écran. La valeur
/// exacte apparaît en touchant une barre.
class BarChart extends StatelessWidget {
  const BarChart({
    super.key,
    required this.title,
    required this.labels,
    required this.series,
    required this.format,
  });

  final String title;
  final List<String> labels;
  final List<BarSeries> series;
  final String Function(int) format;

  static const _height = 140.0;

  @override
  Widget build(BuildContext context) {
    final top = series
        .expand((s) => s.values)
        .fold(1, (a, b) => math.max(a, b));
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            children: [
              for (final s in series)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 10, height: 10, color: s.color),
                    const SizedBox(width: 6),
                    Text(s.name),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < labels.length; i++)
                Expanded(
                  child: Column(
                    children: [
                      SizedBox(
                        height: _height,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (final s in series)
                              Flexible(
                                child: Tooltip(
                                  message: format(s.values[i]),
                                  triggerMode: TooltipTriggerMode.tap,
                                  child: Container(
                                    width: 18,
                                    height: math.max(
                                        2, _height * s.values[i] / top),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 1),
                                    color: s.color,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(labels[i]),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
