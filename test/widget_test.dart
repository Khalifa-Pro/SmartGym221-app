import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartgym221/app/app.dart';
import 'package:smartgym221/app/router/app_router.dart';
import 'package:smartgym221/app/router/destinations.dart';
import 'package:smartgym221/core/database/app_database.dart';
import 'package:smartgym221/core/database/database_provider.dart';
import 'package:smartgym221/features/authentication/presentation/session.dart';
import 'package:smartgym221/core/licensing/license.dart';
import 'package:smartgym221/features/licensing/presentation/license_screen.dart';

void main() {
  const sizes = <String, Size>{
    'petit téléphone': Size(320, 568),
    'téléphone paysage': Size(640, 360),
    'tablette portrait': Size(800, 1280),
    'tablette paysage': Size(1280, 800),
  };

  final paths = [
    '/',
    // '/scanner' demande une vraie caméra : à vérifier sur la tablette.
    '/journalier',
    '/connexion',
    for (final d in adminDestinations) d.path,
  ];

  for (final entry in sizes.entries) {
    testWidgets('aucun débordement : ${entry.key}', (tester) async {
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      final database = AppDatabase(NativeDatabase.memory());
      final container = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(database),
          licenseStatusProvider.overrideWith((ref) async => (
                device: 'TEST',
                model: 'test',
                license: null,
                state: LicenseState.disabled,
              )),
        ],
      );
      addTearDown(database.close);
      addTearDown(container.dispose);
      container.read(sessionProvider.notifier).state = 1;
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const SmartGymApp(),
        ),
      );
      await tester.pumpAndSettle();

      for (final path in paths) {
        container.read(routerProvider).go(path);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: path);
      }
    });
  }
}
