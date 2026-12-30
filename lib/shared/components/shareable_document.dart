import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/theme/app_colors.dart';
import '../../core/widgets/app_page.dart';
import '../../features/settings/presentation/gym_name.dart';
import 'ui.dart';

/// Affiche une carte ou un reçu et le partage en image (WhatsApp, e-mail...)
/// par la feuille de partage d'Android.
class ShareableDocument extends StatefulWidget {
  const ShareableDocument({
    super.key,
    required this.title,
    required this.fileName,
    required this.child,
  });

  final String title;
  final String fileName;
  final Widget child;

  @override
  State<ShareableDocument> createState() => _ShareableDocumentState();
}

class _ShareableDocumentState extends State<ShareableDocument> {
  final _boundary = GlobalKey();

  Future<void> _share() async {
    await runSafely(context, () async {
      final render = _boundary.currentContext!.findRenderObject()!
          as RenderRepaintBoundary;
      final image = await render.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      final folder = await getTemporaryDirectory();
      final file = File('${folder.path}/${widget.fileName}.png');
      await file.writeAsBytes(data!.buffer.asUint8List(), flush: true);
      await Share.shareXFiles([XFile(file.path)], text: widget.title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: AppPage(
        centered: true,
        maxWidth: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: RepaintBoundary(
                key: _boundary,
                child: MediaQuery(
                  data: MediaQuery.of(context)
                      .copyWith(textScaler: TextScaler.noScaling),
                  child: Container(
                    width: 360,
                    color: AppColors.white,
                    padding: const EdgeInsets.all(24),
                    child: DefaultTextStyle(
                      style: const TextStyle(
                          color: AppColors.ink, fontSize: 15, height: 1.5),
                      textAlign: TextAlign.center,
                      child: widget.child,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _share,
              icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 20),
              label: const Text('Partager (WhatsApp, e-mail)'),
            ),
          ],
        ),
      ),
    );
  }
}

/// En-tête commun : logo et nom de la salle.
class DocumentHeader extends StatelessWidget {
  const DocumentHeader({super.key, required this.gym, required this.subtitle});

  final Gym gym;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final logo = gym.logo;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      color: AppColors.ink,
      child: Column(
        children: [
          if (logo != null) ...[
            Container(
              width: 76,
              height: 76,
              padding: const EdgeInsets.all(6),
              color: AppColors.white,
              child: Image.file(logo, fit: BoxFit.contain),
            ),
            const SizedBox(height: 8),
          ],
          Text(gym.name,
              style: const TextStyle(
                  color: AppColors.green,
                  fontSize: 20,
                  fontWeight: FontWeight.w800)),
          Text(subtitle, style: const TextStyle(color: AppColors.white)),
        ],
      ),
    );
  }
}
