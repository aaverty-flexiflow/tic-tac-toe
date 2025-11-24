import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/l10n.dart';

final localeControllerProvider =
    StateNotifierProvider<LocaleController, Locale>(
  (ref) => LocaleController(),
);

class LocaleController extends StateNotifier<Locale> {
  LocaleController() : super(AppLocalizationUtils.defaultLocale);

  void updateLocale(Locale locale) {
    if (AppLocalizationUtils.supportedLanguageCodes
        .contains(locale.languageCode)) {
      state = locale;
    }
  }

  void toggleLocale() {
    final currentIndex = AppLocalizations.supportedLocales
        .indexWhere((element) => element.languageCode == state.languageCode);
    final nextIndex = (currentIndex + 1) %
        AppLocalizations.supportedLocales.length;
    state = AppLocalizations.supportedLocales[nextIndex];
  }
}

