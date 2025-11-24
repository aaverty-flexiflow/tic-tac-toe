import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

class AppLocalizationUtils {
  const AppLocalizationUtils._();

  static Locale get defaultLocale => AppLocalizations.supportedLocales.first;

  static List<String> get supportedLanguageCodes => AppLocalizations
      .supportedLocales
      .map((locale) => locale.languageCode)
      .toList();

  static Locale? localeResolutionCallback(
    Locale? locale,
    Iterable<Locale> supportedLocales,
  ) {
    if (locale == null) {
      return defaultLocale;
    }
    for (final supported in supportedLocales) {
      if (supported.languageCode == locale.languageCode) {
        return supported;
      }
    }
    return defaultLocale;
  }
}

extension BuildContextLocalization on BuildContext {
  AppLocalizations get l10n {
    final localizations = AppLocalizations.of(this);
    if (localizations == null) {
      throw StateError('AppLocalizations not found in context');
    }
    return localizations;
  }
}

