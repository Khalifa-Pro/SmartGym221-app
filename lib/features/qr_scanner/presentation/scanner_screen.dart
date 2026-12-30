import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/sql.dart';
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
  Scan? _scan;
  var _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    final token =
        capture.barcodes.isEmpty ? null : capture.barcodes.first.rawValue;
    if (token == null || _busy || _scan != null) return;
    _busy = true;
    Scan scan;
    try {
      scan = await AccessRepository(ref.read(databaseProvider))
          .scan(token, deviceId: 'tablette');
      if (mounted) refreshData(ref);
    } catch (_) {
      scan = (result: AccessResult.error, name: null, validUntil: null);
    }
    _busy = false;
    if (mounted) setState(() => _scan = scan);
  }

  @override
  Widget build(BuildContext context) {
    final scan = _scan;
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner une carte')),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(controller: _controller, onDetect: _onDetect),
          if (scan != null) _result(scan),
        ],
      ),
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
