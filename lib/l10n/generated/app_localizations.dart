import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Tic Tac Toe'**
  String get appTitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @modeLabel.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get modeLabel;

  /// No description provided for @vsAi.
  ///
  /// In en, this message translates to:
  /// **'Play vs AI'**
  String get vsAi;

  /// No description provided for @localDuel.
  ///
  /// In en, this message translates to:
  /// **'Local duel'**
  String get localDuel;

  /// No description provided for @difficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyLabel;

  /// No description provided for @easyLabel.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easyLabel;

  /// No description provided for @mediumLabel.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get mediumLabel;

  /// No description provided for @hardLabel.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hardLabel;

  /// No description provided for @gameModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Play solo against our adaptive AI or challenge a friend on the same device.'**
  String get gameModeDescription;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Customize how you play, track scores, and manage rounds.'**
  String get settingsDescription;

  /// No description provided for @quickActionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Round management'**
  String get quickActionsLabel;

  /// No description provided for @preferencesLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesLabel;

  /// No description provided for @startingPlayerLabel.
  ///
  /// In en, this message translates to:
  /// **'Starting player'**
  String get startingPlayerLabel;

  /// No description provided for @resetRound.
  ///
  /// In en, this message translates to:
  /// **'Reset round'**
  String get resetRound;

  /// No description provided for @newMatch.
  ///
  /// In en, this message translates to:
  /// **'New match'**
  String get newMatch;

  /// No description provided for @scoreboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Scoreboard'**
  String get scoreboardTitle;

  /// No description provided for @currentTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn'**
  String get currentTurn;

  /// No description provided for @playerOne.
  ///
  /// In en, this message translates to:
  /// **'Player X'**
  String get playerOne;

  /// No description provided for @playerTwo.
  ///
  /// In en, this message translates to:
  /// **'Player O'**
  String get playerTwo;

  /// No description provided for @humanLabel.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get humanLabel;

  /// No description provided for @aiLabel.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get aiLabel;

  /// No description provided for @aiThinking.
  ///
  /// In en, this message translates to:
  /// **'AI is thinking...'**
  String get aiThinking;

  /// No description provided for @tapToPlay.
  ///
  /// In en, this message translates to:
  /// **'Tap a tile to play'**
  String get tapToPlay;

  /// No description provided for @draw.
  ///
  /// In en, this message translates to:
  /// **'Draw'**
  String get draw;

  /// Displayed when a player wins the round.
  ///
  /// In en, this message translates to:
  /// **'{playerName} wins!'**
  String victoryMessage(String playerName);

  /// No description provided for @emptyTile.
  ///
  /// In en, this message translates to:
  /// **'Empty tile {position}'**
  String emptyTile(int position);

  /// No description provided for @tileWithSymbol.
  ///
  /// In en, this message translates to:
  /// **'Tile {position} with {symbol}'**
  String tileWithSymbol(int position, String symbol);

  /// No description provided for @errorInvalidIndex.
  ///
  /// In en, this message translates to:
  /// **'Invalid tile ({index}).'**
  String errorInvalidIndex(int index);

  /// No description provided for @errorCellOccupied.
  ///
  /// In en, this message translates to:
  /// **'Tile {index} is already taken.'**
  String errorCellOccupied(int index);

  /// No description provided for @errorBoardFull.
  ///
  /// In en, this message translates to:
  /// **'The board is full.'**
  String get errorBoardFull;

  /// No description provided for @errorInvalidMove.
  ///
  /// In en, this message translates to:
  /// **'Invalid move. Try again.'**
  String get errorInvalidMove;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @toastRoundReset.
  ///
  /// In en, this message translates to:
  /// **'Round reset.'**
  String get toastRoundReset;

  /// No description provided for @toastNewMatch.
  ///
  /// In en, this message translates to:
  /// **'New match started.'**
  String get toastNewMatch;

  /// No description provided for @toastStarterToggled.
  ///
  /// In en, this message translates to:
  /// **'Starting player changed.'**
  String get toastStarterToggled;

  /// No description provided for @toastVictory.
  ///
  /// In en, this message translates to:
  /// **'{playerName} wins!'**
  String toastVictory(String playerName);

  /// No description provided for @toastDraw.
  ///
  /// In en, this message translates to:
  /// **'It\'s a draw.'**
  String get toastDraw;

  /// No description provided for @toastError.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete the action.'**
  String get toastError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
