import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
import '../../../core/services/device.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/app_page.dart';
import '../data/access_repository.dart';
import '../domain/access_rules.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  final _controller = MobileScannerController();
  final _player = AudioPlayer();
  Scan? _scan;
  var _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    _player.dispose();
    super.dispose();
  }

  /// Un seul bip : aigu si l'accès est autorisé, grave s'il est refusé.
  Future<void> _beep(bool granted) async {
    try {
      await _player.stop();
      await _player.play(
          AssetSource('sounds/${granted ? 'granted' : 'denied'}.wav'));
    } catch (_) {
      // Un problème de son ne doit pas bloquer l'accès.
    }
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    final token =
        capture.barcodes.isEmpty ? null : capture.barcodes.first.rawValue;
    if (token == null || _busy || _scan != null) return;
    _busy = true;
    Scan scan;
    try {
      scan = await AccessRepository(ref.read(databaseProvider))
          .scan(token, deviceId: await deviceId());
      if (mounted) refreshData(ref);
    } catch (_) {
      scan = (result: AccessResult.error, name: null, validUntil: null);
    }
    _busy = false;
    if (!mounted) return;
    setState(() => _scan = scan);
    await _beep(scan.result == AccessResult.granted);
  }

  @override
  Widget build(BuildContext context) {
    final scan = _scan;
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner une carte')),
      body: Stack(
        fit: StackFit.expand,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final side =
                  math.min(constraints.biggest.shortestSide * 0.7, 360.0);
              final window = Rect.fromCenter(
                center: constraints.biggest.center(Offset.zero),
                width: side,
                height: side,
              );
              return Stack(
                fit: StackFit.expand,
                children: [
                  MobileScanner(
                    controller: _controller,
                    scanWindow: window,
                    onDetect: _onDetect,
                  ),
                  CustomPaint(painter: _FramePainter(window)),
                  Positioned(
                    left: 16,
                    right: 16,
                    top: 16,
                    child: Text(
                      'Placez le QR code dans le cadre',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: AppColors.white),
                    ),
                  ),
                  Positioned(
                    right: 20,
                    bottom: 20,
                    child: SafeArea(child: _torch()),
                  ),
                ],
              );
            },
          ),
          if (scan != null) _result(scan),
        ],
      ),
    );
  }

  Widget _torch() {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, state, _) {
        final on = state.torchState == TorchState.on;
        final available = state.torchState != TorchState.unavailable;
        return FloatingActionButton.extended(
          backgroundColor: on ? AppColors.green : AppColors.ink,
          foregroundColor: on ? AppColors.ink : AppColors.white,
          onPressed: available ? _controller.toggleTorch : null,
          icon: const FaIcon(FontAwesomeIcons.bolt, size: 18),
          label: Text(!available
              ? 'Pas de lampe'
              : on
                  ? 'Éteindre la lampe'
                  : 'Allumer la lampe'),
        );
      },
    );
  }

  Widget _result(Scan scan) {
    final granted = scan.result == AccessResult.granted;
    final background = granted ? AppColors.green : const Color(0xFFB3261E);
    final color = granted ? AppColors.ink : AppColors.white;
    final until = scan.validUntil;
    return Material(
      color: background,
      child: AppPage(
        centered: true,
        maxWidth: 480,
        child: DefaultTextStyle.merge(
          style: TextStyle(color: color, fontSize: 18),
          textAlign: TextAlign.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(
                granted
                    ? FontAwesomeIcons.circleCheck
                    : FontAwesomeIcons.circleXmark,
                size: 80,
                color: color,
              ),
              const SizedBox(height: 20),
              Text(scan.result.label,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w800)),
              if (scan.name != null) Text(scan.name!),
              if (granted && until != null)
                Text("Valable jusqu'au ${frDate(until)}"),
              const SizedBox(height: 32),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.ink,
                ),
                onPressed: () => setState(() => _scan = null),
                child: const Text('Scanner suivant'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Assombrit l'image autour du carré et dessine ses quatre coins.
class _FramePainter extends CustomPainter {
  const _FramePainter(this.window);

  final Rect window;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(Offset.zero & size)
        ..addRect(window),
      Paint()..color = Colors.black.withValues(alpha: 0.6),
    );
    final line = Paint()
      ..color = AppColors.green
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    const length = 40.0;
    for (final (corner, dx, dy) in [
      (window.topLeft, 1.0, 1.0),
      (window.topRight, -1.0, 1.0),
      (window.bottomLeft, 1.0, -1.0),
      (window.bottomRight, -1.0, -1.0),
    ]) {
      canvas.drawLine(corner, corner + Offset(length * dx, 0), line);
      canvas.drawLine(corner, corner + Offset(0, length * dy), line);
    }
  }

  @override
  bool shouldRepaint(_FramePainter old) => old.window != window;
}
