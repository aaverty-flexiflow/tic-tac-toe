// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tic_tac_toe/app/app.dart';
import 'package:tic_tac_toe/app/di/locator.dart';
import 'package:tic_tac_toe/features/game/presentation/widgets/game_board.dart';
import 'package:tic_tac_toe/features/game/presentation/widgets/scoreboard.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await configureDependencies();
  });

  testWidgets('l’application affiche l’écran de jeu', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: TicTacToeApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byType(GameBoardView), findsOneWidget);
    expect(find.byType(Scoreboard), findsOneWidget);
  });
}
