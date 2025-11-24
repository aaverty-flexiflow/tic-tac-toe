import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../constants/ui_constants.dart';

enum AppToastType { info, success, warning, error }

class AppToast {
  const AppToast._();

  static bool _enabled = true;

  static void setEnabled(bool value) {
    _enabled = value;
  }

  static void show(
    BuildContext context, {
    required String message,
    AppToastType type = AppToastType.info,
  }) {
    if (!_enabled) {
      return;
    }
    final palette = _ToastPalette.resolve(Theme.of(context).colorScheme, type);
    final fToast = FToast()..init(context);
    fToast.showToast(
      gravity: ToastGravity.TOP,
      toastDuration: const Duration(seconds: 2),
      fadeDuration: const Duration(milliseconds: UIConstants.animationDurationNormal),
      child: _ToastContent(
        message: message,
        palette: palette,
      ),
    );
  }
}

class _ToastContent extends StatelessWidget {
  const _ToastContent({
    required this.message,
    required this.palette,
  });

  final String message;
  final _ToastPalette palette;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: UIConstants.paddingXXXL),
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(UIConstants.radiusM),
        color: palette.background,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: UIConstants.paddingXXXL,
            vertical: UIConstants.paddingXL,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(palette.icon, color: palette.foreground),
              const SizedBox(width: UIConstants.spacingM),
              Flexible(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: palette.foreground,
                        fontWeight: UIConstants.fontWeightNormal,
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

class _ToastPalette {
  const _ToastPalette({
    required this.background,
    required this.foreground,
    required this.icon,
  });

  final Color background;
  final Color foreground;
  final IconData icon;

  static _ToastPalette resolve(ColorScheme scheme, AppToastType type) {
    switch (type) {
      case AppToastType.success:
        return _ToastPalette(
          background: scheme.primaryContainer,
          foreground: scheme.onPrimaryContainer,
          icon: Icons.check_circle_outline,
        );
      case AppToastType.warning:
        return _ToastPalette(
          background: scheme.secondaryContainer,
          foreground: scheme.onSecondaryContainer,
          icon: Icons.warning_amber_rounded,
        );
      case AppToastType.error:
        return _ToastPalette(
          background: scheme.errorContainer,
          foreground: scheme.onErrorContainer,
          icon: Icons.error_outline,
        );
      case AppToastType.info:
        return _ToastPalette(
          background: scheme.surfaceContainerHighest,
          foreground: scheme.onSurface,
          icon: Icons.info_outline,
        );
    }
  }
}

