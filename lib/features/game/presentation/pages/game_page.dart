import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/ui_constants.dart';
import '../../../../core/ui/app_toast.dart';
import '../../../../l10n/l10n.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';
import '../controllers/game_controller.dart';
import '../models/game_feedback.dart';
import '../providers/game_providers.dart';
import '../states/game_view_state.dart';
import '../widgets/game_board.dart';
import '../widgets/scoreboard.dart';
import '../widgets/status_banner.dart';
import 'settings_page.dart';

class GamePage extends ConsumerWidget {
  const GamePage({super.key});

  static const routePath = '/';
  static const routeName = 'game';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
            ref.listen<GameViewState>(gameControllerProvider, (previous, next) {
              final l10n = context.l10n;

              final hasNewFeedback =
                  next.feedback != null && next.feedback != previous?.feedback;
              if (hasNewFeedback) {
                AppToast.show(
                  context,
                  message: next.feedback!.resolve(l10n),
                  type: _mapToastType(next.feedback!.type),
                );
              }

              final statusChanged = previous?.status != next.status;
              if (!statusChanged || next.status == GameStatus.inProgress) {
                return;
              }

              if (next.status == GameStatus.won && next.winner != null) {
                final winnerName =
                    next.winner == PlayerSymbol.x ? l10n.playerOne : l10n.playerTwo;
                AppToast.show(
                  context,
                  message: l10n.toastVictory(winnerName),
                  type: AppToastType.success,
                );
                return;
              }

              if (next.status == GameStatus.draw) {
                AppToast.show(
                  context,
                  message: l10n.toastDraw,
                  type: AppToastType.info,
                );
              }
            });

    final state = ref.watch(gameControllerProvider);
    final controller = ref.watch(gameControllerProvider.notifier);
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: colors.surface,
        elevation: 4,
        shadowColor: colors.shadow.withValues(alpha: UIConstants.alphaXS),
        title: Semantics(
          label: l10n.appTitle,
          header: true,
          child: Text(l10n.appTitle),
        ),
        actions: [
          Semantics(
            label: l10n.resetRound,
            button: true,
            child: IconButton(
              tooltip: l10n.resetRound,
              onPressed: () => controller.resetRound(),
              icon: const Icon(Icons.refresh),
            ),
          ),
          Semantics(
            label: l10n.startingPlayerLabel,
            button: true,
            child: IconButton(
              tooltip: l10n.startingPlayerLabel,
              onPressed: controller.toggleStartingPlayer,
              icon: const Icon(Icons.swap_horiz_rounded),
            ),
          ),
          Semantics(
            label: l10n.newMatch,
            button: true,
            child: IconButton(
              tooltip: l10n.newMatch,
              onPressed: () => controller.resetRound(keepScore: false),
              icon: const Icon(Icons.flag_outlined),
            ),
          ),
          Semantics(
            label: l10n.settingsTitle,
            button: true,
            child: IconButton(
              tooltip: l10n.settingsTitle,
              onPressed: () => context.pushNamed(SettingsPage.routeName),
              icon: const Icon(Icons.settings_outlined),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 800;
          final boardSection = _BoardSection(
            state: state,
            controller: controller,
          );
          final scoreboardSection = _ScoreboardSection(state: state);

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: UIConstants.paddingXXXL,
            ),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 5, child: boardSection),
                      const SizedBox(width: UIConstants.spacingXXXL),
                      Expanded(flex: 3, child: scoreboardSection),
                    ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        boardSection,
                        const SizedBox(height: UIConstants.paddingXXXL),
                        scoreboardSection,
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class _BoardSection extends StatelessWidget {
  const _BoardSection({required this.state, required this.controller});

  final GameViewState state;
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: UIConstants.paddingXXL),
          GameStatusBanner(state: state),
          const SizedBox(height: UIConstants.paddingXXL),
          AnimatedScale(
            duration: const Duration(
              milliseconds: UIConstants.animationDurationVerySlow,
            ),
            curve: Curves.easeOutBack,
            scale: state.status.isTerminal ? 0.90 : 1,
            child: GameBoardView(
              state: state,
              onTileSelected: controller.onTileTapped,
            ),
          ),
          const SizedBox(height: UIConstants.paddingXXL),
        ],
      ),
    );
  }
}

class _ScoreboardSection extends StatelessWidget {
  const _ScoreboardSection({required this.state});

  final GameViewState state;

  @override
  Widget build(BuildContext context) {
    return Scoreboard(state: state);
  }
}

AppToastType _mapToastType(GameFeedbackType type) {
  switch (type) {
    case GameFeedbackType.success:
      return AppToastType.success;
    case GameFeedbackType.warning:
      return AppToastType.warning;
    case GameFeedbackType.error:
      return AppToastType.error;
    case GameFeedbackType.info:
      return AppToastType.info;
  }
}
