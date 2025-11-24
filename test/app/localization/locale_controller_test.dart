import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tic_tac_toe/app/localization/locale_controller.dart';
import 'package:tic_tac_toe/l10n/l10n.dart';

void main() {
  group('LocaleController', () {
    test('initial state should match default locale', () {
      final controller = LocaleController();

      expect(controller.state, AppLocalizationUtils.defaultLocale);
    });

    test('updateLocale should switch to supported locales only', () {
      final controller = LocaleController();

      controller.updateLocale(const Locale('fr'));
      expect(controller.state.languageCode, 'fr');

      controller.updateLocale(const Locale('es'));
      expect(controller.state.languageCode, 'fr');
    });

    test('toggleLocale should cycle through supported locales', () {
      final controller = LocaleController();

      final firstLocale = controller.state;
      controller.toggleLocale();
      expect(
        controller.state.languageCode ==
            AppLocalizations.supportedLocales[1].languageCode,
        true,
      );

      controller.toggleLocale();
      expect(controller.state, firstLocale);
    });
  });
}
