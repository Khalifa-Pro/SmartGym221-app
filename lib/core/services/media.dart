import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../security/secrets.dart';

final appFolderProvider = FutureProvider<String>(
    (ref) async => (await getApplicationDocumentsDirectory()).path);

/// La base ne garde que le nom du fichier : il reste valable après une
/// restauration sur une autre tablette.
File mediaFile(String folder, String name) => File('$folder/media/$name');

Future<String?> _pick(ImageSource source) async {
  final picked = await ImagePicker()
      .pickImage(source: source, maxWidth: 800, imageQuality: 85);
  if (picked == null) return null;
  final folder = (await getApplicationDocumentsDirectory()).path;
  await Directory('$folder/media').create(recursive: true);
  final name = '${randomHex(12)}.jpg';
  await File(picked.path).copy(mediaFile(folder, name).path);
  return name;
}

/// Propose l'appareil photo ou la galerie ; renvoie le nom du fichier créé.
Future<String?> pickImage(BuildContext context) async {
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    useSafeArea: true,
    builder: (context) => SafeArea(
      child: Wrap(
        children: [
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.camera, size: 18),
            title: const Text('Prendre une photo'),
            onTap: () => Navigator.pop(context, ImageSource.camera),
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.image, size: 18),
            title: const Text('Choisir dans la galerie'),
            onTap: () => Navigator.pop(context, ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  return source == null ? null : _pick(source);
}
