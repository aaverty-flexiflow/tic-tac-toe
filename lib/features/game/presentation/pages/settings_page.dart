import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/locale_controller.dart';
import '../../../../core/constants/ui_constants.dart';
import '../../../../l10n/l10n.dart';
import '../providers/game_providers.dart';
import '../widgets/control_panel.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  static const routePath = '/settings';
  static const routeName = 'settings';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(gameControllerProvider);
    final controller = ref.watch(gameControllerProvider.notifier);
    final localeController = ref.read(localeControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(l10n.settingsTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(UIConstants.paddingXXXL),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.settingsDescription,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: UIConstants.paddingXXXL),
              GameControlPanel(
                state: state,
                onModeChanged: controller.changeMode,
                onDifficultyChanged: controller.changeDifficulty,
                onResetRound: () => controller.resetRound(),
                onNewMatch: () => controller.resetRound(keepScore: false),
                onToggleLocale: localeController.toggleLocale,
                onToggleStarter: controller.toggleStartingPlayer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

