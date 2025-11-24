import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../l10n/l10n.dart';
import '../../domain/entities/player_symbol.dart';
import '../states/game_view_state.dart';

class GameBoardView extends StatelessWidget {
  const GameBoardView({
    super.key,
    required this.state,
    required this.onTileSelected,
  });

  final GameViewState state;
  final void Function(int index) onTileSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isTerminal = state.status.isTerminal;

    return AspectRatio(
      aspectRatio: AppConstants.boardAspectRatio,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colors.surfaceContainerHighest.withValues(
                alpha: UIConstants.alphaXL,
              ),
              colors.surface,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(UIConstants.radiusXL),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(alpha: UIConstants.alphaXS),
              blurRadius: UIConstants.shadowBlurM,
              offset: const Offset(0, UIConstants.shadowOffsetM),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.paddingL),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(UIConstants.radiusL),
            child: Stack(
              children: [
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: AppConstants.boardDimension,
                    crossAxisSpacing: UIConstants.spacingM,
                    mainAxisSpacing: UIConstants.spacingM,
                  ),
                  itemCount: AppConstants.boardSize,
                  itemBuilder: (context, index) {
                    final symbol = state.board.cells[index];
                            final highlighted =
                                state.winningPattern?.contains(index) ?? false;
                    return _Tile(
                      index: index,
                      symbol: symbol,
                      disabled: state.isBoardLocked || symbol != null,
                      onTap: onTileSelected,
                              highlighted: highlighted,
                    );
                  },
                ),
                if (isTerminal)
                  AnimatedOpacity(
                    duration: const Duration(
                      milliseconds: UIConstants.animationDurationNormal,
                    ),
                    opacity: UIConstants.alphaM,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            colors.primary.withValues(
                              alpha: UIConstants.alphaL,
                            ),
                            colors.secondary.withValues(
                              alpha: UIConstants.alphaL,
                            ),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.index,
    required this.symbol,
    required this.disabled,
    required this.onTap,
    required this.highlighted,
  });

  final int index;
  final PlayerSymbol? symbol;
  final bool disabled;
  final void Function(int) onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final baseColor = highlighted
        ? colors.secondaryContainer.withValues(alpha: UIConstants.alphaXL)
        : colors.surface;
    final borderColor = highlighted
        ? colors.secondary
        : colors.outline.withValues(alpha: UIConstants.alphaXXL);

    return Semantics(
      label: symbol == null
          ? l10n.emptyTile(index + 1)
          : l10n.tileWithSymbol(
              index + 1,
              symbol == PlayerSymbol.x ? l10n.playerOne : l10n.playerTwo,
            ),
      button: !disabled && symbol == null,
      enabled: !disabled,
      child: AnimatedOpacity(
        duration: const Duration(
          milliseconds: UIConstants.animationDurationFast,
        ),
        opacity: disabled && symbol == null ? UIConstants.alphaDisabled : 1,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(UIConstants.radiusM),
            color: baseColor,
            border: Border.all(
              color: borderColor,
              width: highlighted
                  ? UIConstants.borderWidthM * 1.5
                  : UIConstants.borderWidthM,
            ),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: UIConstants.alphaXS),
                blurRadius: highlighted
                    ? UIConstants.shadowBlurM
                    : UIConstants.shadowBlurS,
                offset: const Offset(0, UIConstants.shadowOffsetS),
              ),
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(UIConstants.radiusM),
            onTap: disabled ? null : () => onTap(index),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(
                  milliseconds: UIConstants.animationDurationMedium,
                ),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(scale: animation, child: child),
                ),
                child: symbol == null
                    ? const SizedBox.shrink(key: ValueKey('empty'))
                    : Builder(
                        builder: (_) {
                          final resolvedSymbol = symbol!;
                          return Text(
                            resolvedSymbol.label,
                            key: ValueKey('${resolvedSymbol.label}-$index'),
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(
                                  color: resolvedSymbol == PlayerSymbol.x
                                      ? colors.primary
                                      : colors.secondary,
                                  fontWeight: UIConstants.fontWeightBold,
                                ),
                          );
                        },
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
