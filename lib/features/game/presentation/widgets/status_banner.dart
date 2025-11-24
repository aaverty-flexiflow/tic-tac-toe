import 'package:flutter/material.dart';

import '../../../../core/constants/ui_constants.dart';
import '../../../../l10n/l10n.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/player_symbol.dart';
import '../states/game_view_state.dart';

class GameStatusBanner extends StatelessWidget {
  const GameStatusBanner({super.key, required this.state});

  final GameViewState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;

    String message;
    IconData icon;
    Color background;

    if (state.status == GameStatus.won && state.winner != null) {
      final isX = state.winner == PlayerSymbol.x;
      message = l10n.victoryMessage(isX ? l10n.playerOne : l10n.playerTwo);
      icon = Icons.emoji_events_outlined;
      background = (isX ? colors.primary : colors.secondary).withValues(
        alpha: UIConstants.alphaS,
      );
    } else if (state.status == GameStatus.draw) {
      message = l10n.draw;
      icon = Icons.handshake_outlined;
      background = colors.surfaceContainerHighest.withValues(
        alpha: UIConstants.alphaXL,
      );
    } else if (state.isAiThinking) {
      message = l10n.aiThinking;
      icon = Icons.query_stats;
      background = colors.primary.withValues(alpha: UIConstants.alphaS);
    } else {
      final isXTurn = state.currentTurn == PlayerSymbol.x;
      message =
          '${l10n.currentTurn}: '
          '${isXTurn ? l10n.playerOne : l10n.playerTwo}';
      icon = Icons.timelapse;
      background = colors.surfaceContainerHighest.withValues(
        alpha: UIConstants.alphaXL,
      );
    }

    return Semantics(
      label: message,
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: UIConstants.paddingXXL,
          vertical: UIConstants.spacingXL,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(UIConstants.radiusS),
        ),
        child: Row(
          children: [
            Icon(icon, color: colors.onSurfaceVariant),
            const SizedBox(width: UIConstants.spacingM),
            Expanded(
              child: Text(
                message,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(
                    fontWeight: UIConstants.fontWeightNormal,
                  ),
              ),
            ),
            if (state.isAiThinking)
              const SizedBox(
                height: UIConstants.paddingXXL,
                width: UIConstants.paddingXXL,
                child: CircularProgressIndicator(
                  strokeWidth: UIConstants.borderWidthM,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
