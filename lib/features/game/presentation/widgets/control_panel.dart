import 'package:flutter/material.dart';

import '../../../../core/constants/ui_constants.dart';
import '../../../../l10n/l10n.dart';
import '../../domain/entities/game_difficulty.dart';
import '../../domain/entities/game_mode.dart';
import '../states/game_view_state.dart';

class GameControlPanel extends StatelessWidget {
  const GameControlPanel({
    super.key,
    required this.state,
    required this.onModeChanged,
    required this.onDifficultyChanged,
    required this.onResetRound,
    required this.onNewMatch,
    required this.onToggleLocale,
    required this.onToggleStarter,
  });

  final GameViewState state;
  final void Function(GameMode mode) onModeChanged;
  final void Function(GameDifficulty difficulty) onDifficultyChanged;
  final VoidCallback onResetRound;
  final VoidCallback onNewMatch;
  final VoidCallback onToggleLocale;
  final VoidCallback onToggleStarter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Semantics(
      label: l10n.settingsTitle,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.paddingXXXL),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.gameModeDescription,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: UIConstants.spacingXL),
                _SectionTitle(label: l10n.modeLabel),
                const SizedBox(height: UIConstants.spacingS),
                SegmentedButton<GameMode>(
                  segments: [
                    ButtonSegment(
                      value: GameMode.versusAi,
                      label: Text(l10n.vsAi),
                      icon: const Icon(Icons.smart_toy_outlined),
                    ),
                    ButtonSegment(
                      value: GameMode.local,
                      label: Text(l10n.localDuel),
                      icon: const Icon(Icons.people_outline),
                    ),
                  ],
                  selected: {state.settings.mode},
                  onSelectionChanged: (selection) =>
                      onModeChanged(selection.first),
                ),
                if (state.settings.mode.isVersusAi) ...[
                  const SizedBox(height: UIConstants.paddingXXL),
                  _SectionTitle(label: l10n.difficultyLabel),
                  const SizedBox(height: UIConstants.spacingS),
                  Wrap(
                    spacing: UIConstants.spacingXL,
                    runSpacing: UIConstants.spacingS,
                    children: GameDifficulty.values.map((difficulty) {
                      final isSelected =
                          state.settings.difficulty == difficulty;
                      final label = switch (difficulty) {
                        GameDifficulty.easy => l10n.easyLabel,
                        GameDifficulty.medium => l10n.mediumLabel,
                        GameDifficulty.hard => l10n.hardLabel,
                      };
                      return ChoiceChip(
                        label: Text(label),
                        selected: isSelected,
                        onSelected: (_) => onDifficultyChanged(difficulty),
                      );
                    }).toList(),
                  ),
                ],
                const SizedBox(height: UIConstants.paddingXXXL),
                _SectionTitle(label: l10n.quickActionsLabel),
                const SizedBox(height: UIConstants.spacingM),
                SizedBox(
                  width: double.infinity,
                  child: Semantics(
                        label: l10n.resetRound,
                    button: true,
                    child: FilledButton.icon(
                      onPressed: onResetRound,
                      icon: const Icon(Icons.refresh),
                            label: Text(l10n.resetRound),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.spacingM),
                SizedBox(
                  width: double.infinity,
                  child: Semantics(
                    label: l10n.newMatch,
                    button: true,
                    child: OutlinedButton.icon(
                      onPressed: onNewMatch,
                      icon: const Icon(Icons.flag_outlined),
                      label: Text(l10n.newMatch),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.paddingXXXL),
                _SectionTitle(label: l10n.preferencesLabel),
                const SizedBox(height: UIConstants.spacingM),
                SizedBox(
                  width: double.infinity,
                  child: Semantics(
                    label: l10n.startingPlayerLabel,
                    button: true,
                    child: OutlinedButton.icon(
                      onPressed: onToggleStarter,
                      icon: const Icon(Icons.swap_horiz_rounded),
                      label: Text(l10n.startingPlayerLabel),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.spacingM),
                SizedBox(
                  width: double.infinity,
                  child: Semantics(
                    label: l10n.language,
                    button: true,
                    child: OutlinedButton.icon(
                      onPressed: onToggleLocale,
                      icon: const Icon(Icons.language),
                      label: Text(l10n.language),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
    );
  }
}
