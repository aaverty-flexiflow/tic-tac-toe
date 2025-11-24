import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/features/game/domain/entities/game_difficulty.dart';
import 'package:tic_tac_toe/features/game/domain/entities/game_mode.dart';
import 'package:tic_tac_toe/features/game/presentation/states/game_view_state.dart';
import 'package:tic_tac_toe/features/game/presentation/widgets/control_panel.dart';
import 'package:tic_tac_toe/l10n/l10n.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Widget buildTestWidget({
    required GameViewState state,
    required void Function(GameMode) onModeChanged,
    required void Function(GameDifficulty) onDifficultyChanged,
    required VoidCallback onReset,
    required VoidCallback onNewMatch,
    required VoidCallback onToggleLocale,
    required VoidCallback onToggleStarter,
  }) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: AppLocalizationUtils.defaultLocale,
      home: Scaffold(
        body: GameControlPanel(
          state: state,
          onModeChanged: onModeChanged,
          onDifficultyChanged: onDifficultyChanged,
          onResetRound: onReset,
          onNewMatch: onNewMatch,
          onToggleLocale: onToggleLocale,
          onToggleStarter: onToggleStarter,
        ),
      ),
    );
  }

  testWidgets('interactions déclenchent les callbacks attendus', (tester) async {
    var selectedMode = GameMode.versusAi;
    var selectedDifficulty = GameDifficulty.easy;
    var resetCalls = 0;
    var newMatchCalls = 0;
    var toggleLocaleCalls = 0;
    var toggleStarterCalls = 0;

    await tester.pumpWidget(
      buildTestWidget(
        state: GameViewState.initial(),
        onModeChanged: (mode) => selectedMode = mode,
        onDifficultyChanged: (difficulty) => selectedDifficulty = difficulty,
        onReset: () => resetCalls++,
        onNewMatch: () => newMatchCalls++,
        onToggleLocale: () => toggleLocaleCalls++,
        onToggleStarter: () => toggleStarterCalls++,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Local duel'));
    await tester.pumpAndSettle();
    expect(selectedMode, GameMode.local);

    await tester.tap(find.text('Hard'));
    await tester.pumpAndSettle();
    expect(selectedDifficulty, GameDifficulty.hard);

    await tester.tap(find.text('Reset round'));
    await tester.pumpAndSettle();
    expect(resetCalls, 1);

    await tester.tap(find.text('New match'));
    await tester.pumpAndSettle();
    expect(newMatchCalls, 1);

    await tester.tap(find.byIcon(Icons.language));
    await tester.pumpAndSettle();
    expect(toggleLocaleCalls, 1);

    await tester.tap(find.byIcon(Icons.swap_horiz_rounded).last);
    await tester.pumpAndSettle();
    expect(toggleStarterCalls, 1);
  });

  testWidgets('les choix de difficulté disparaissent en mode local',
      (tester) async {
    final localState = GameViewState.initial().copyWith(
      settings: GameViewState.initial()
          .settings
          .copyWith(mode: GameMode.local),
    );

    await tester.pumpWidget(
      buildTestWidget(
        state: localState,
        onModeChanged: (_) {},
        onDifficultyChanged: (_) {},
        onReset: () {},
        onNewMatch: () {},
        onToggleLocale: () {},
        onToggleStarter: () {},
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hard'), findsNothing);
  });
}

