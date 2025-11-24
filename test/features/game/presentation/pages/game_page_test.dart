import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tic_tac_toe/app/di/locator.dart';
import 'package:tic_tac_toe/features/game/presentation/pages/game_page.dart';
import 'package:tic_tac_toe/l10n/l10n.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await configureDependencies();
  });

  testWidgets('affiche la grille et permet de jouer un coup', (tester) async {
    tester.view
      ..physicalSize = const Size(420, 900)
      ..devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: AppLocalizationUtils.defaultLocale,
          home: const GamePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);

    final firstTile = find.byType(InkWell).first;
    await tester.tap(firstTile);
    await tester.pumpAndSettle();

    expect(find.text('X'), findsWidgets);
  });
}
