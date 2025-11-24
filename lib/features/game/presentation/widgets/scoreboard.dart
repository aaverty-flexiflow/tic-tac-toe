import 'package:flutter/material.dart';

import '../../../../core/constants/ui_constants.dart';
import '../../../../l10n/l10n.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';
import '../states/game_view_state.dart';

class Scoreboard extends StatelessWidget {
  const Scoreboard({super.key, required this.state});

  final GameViewState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final infoText = _message(l10n);
    return Semantics(
      label: l10n.scoreboardTitle,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.paddingXXXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.scoreboardTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: UIConstants.spacingM),
              Row(
                children: [
                  _ScoreEntry(
                    label: l10n.playerOne,
                    score: state.scoreboard[PlayerSymbol.x] ?? 0,
                    color: colors.primary,
                  ),
                  const SizedBox(width: UIConstants.spacingXL),
                  _ScoreEntry(
                    label: l10n.playerTwo,
                    score: state.scoreboard[PlayerSymbol.o] ?? 0,
                    color: colors.secondary,
                  ),
                ],
              ),
              const SizedBox(height: UIConstants.spacingXL),
              const Divider(),
              const SizedBox(height: UIConstants.spacingM),
              AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: UIConstants.animationDurationMedium,
                ),
                child: Text(
                  infoText,
                  key: ValueKey(infoText),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

          String _message(AppLocalizations l10n) {
    if (state.status == GameStatus.won && state.winner != null) {
      final isX = state.winner == PlayerSymbol.x;
      return l10n.victoryMessage(isX ? l10n.playerOne : l10n.playerTwo);
    }
    if (state.status == GameStatus.draw) {
      return l10n.draw;
    }
    if (state.isAiThinking) {
      return l10n.aiThinking;
    }
            final feedback = state.feedback?.resolve(l10n);
            if (feedback != null) {
              return feedback;
            }
            return l10n.tapToPlay;
  }
}

class _ScoreEntry extends StatelessWidget {
  const _ScoreEntry({
    required this.label,
    required this.score,
    required this.color,
  });

  final String label;
  final int score;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        label: '$label: $score',
        value: score.toString(),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: UIConstants.paddingXXL),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(UIConstants.radiusM),
            color: color.withValues(alpha: UIConstants.alphaS),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: UIConstants.fontWeightNormal,
                  color: color,
                ),
              ),
              const SizedBox(height: UIConstants.spacingS),
              AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: UIConstants.animationDurationFast,
                ),
                child: Text(
                  '$score',
                  key: ValueKey(score),
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
