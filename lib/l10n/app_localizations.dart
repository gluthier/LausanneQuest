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
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @homeInfo.
  ///
  /// In en, this message translates to:
  /// **'Investigate across the city\n to solve the murder of the\n Lausanne Watchman.'**
  String get homeInfo;

  /// No description provided for @homeStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get homeStart;

  /// No description provided for @homeCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get homeCredits;

  /// No description provided for @homeEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get homeEnglish;

  /// No description provided for @homeFrench.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get homeFrench;

  /// No description provided for @creditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get creditsTitle;

  /// No description provided for @creditsInfo.
  ///
  /// In en, this message translates to:
  /// **'Application developed as part of the Advanced Mobile Application course in the spring semester of 2025, within the framework of the Master of Science in Engineering at HES-SO.'**
  String get creditsInfo;

  /// No description provided for @creditsContributorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get creditsContributorsLabel;

  /// No description provided for @creditsSimon.
  ///
  /// In en, this message translates to:
  /// **'Simon Walther @SimWalther'**
  String get creditsSimon;

  /// No description provided for @creditsGabriel.
  ///
  /// In en, this message translates to:
  /// **'Gabriel Luthier @gluthier'**
  String get creditsGabriel;

  /// No description provided for @rulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Overview'**
  String get rulesTitle;

  /// No description provided for @rule1Title.
  ///
  /// In en, this message translates to:
  /// **'Objective'**
  String get rule1Title;

  /// No description provided for @rule1Description.
  ///
  /// In en, this message translates to:
  /// **'Solve the murder of the Lausanne Watchman.'**
  String get rule1Description;

  /// No description provided for @rule2Title.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get rule2Title;

  /// No description provided for @rule2Description.
  ///
  /// In en, this message translates to:
  /// **'Head to the Flon district to start the game.'**
  String get rule2Description;

  /// No description provided for @rule3Title.
  ///
  /// In en, this message translates to:
  /// **'Points of Interest'**
  String get rule3Title;

  /// No description provided for @rule3Description.
  ///
  /// In en, this message translates to:
  /// **'Visit different locations in the city to gather clues.'**
  String get rule3Description;

  /// No description provided for @rule4Title.
  ///
  /// In en, this message translates to:
  /// **'Confessions, Clues, and Evidence'**
  String get rule4Title;

  /// No description provided for @rule4Description.
  ///
  /// In en, this message translates to:
  /// **'The story will unfold progressively as you find clues.'**
  String get rule4Description;

  /// No description provided for @rule5Title.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get rule5Title;

  /// No description provided for @rule5Description.
  ///
  /// In en, this message translates to:
  /// **'Identify the culprit once all clues have been gathered.'**
  String get rule5Description;

  /// No description provided for @rulesPermissionAuthorised.
  ///
  /// In en, this message translates to:
  /// **'GPS access permission granted.'**
  String get rulesPermissionAuthorised;

  /// No description provided for @rulesContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get rulesContinue;

  /// No description provided for @rulesStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get rulesStart;

  /// No description provided for @rulesNeedPermission.
  ///
  /// In en, this message translates to:
  /// **'GPS access permission required.\nPlease accept to continue.'**
  String get rulesNeedPermission;

  /// No description provided for @rulesNeedPermissionFromOptions.
  ///
  /// In en, this message translates to:
  /// **'GPS access permission required.\nPlease enable it in settings to continue.'**
  String get rulesNeedPermissionFromOptions;

  /// No description provided for @rulesOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get rulesOpenSettings;

  /// No description provided for @gameTitle.
  ///
  /// In en, this message translates to:
  /// **'Lausanne Quest'**
  String get gameTitle;

  /// No description provided for @gameReachPOIMessage.
  ///
  /// In en, this message translates to:
  /// **'Reach the point of interest to discover clues.'**
  String get gameReachPOIMessage;

  /// No description provided for @gameValidate.
  ///
  /// In en, this message translates to:
  /// **'Validate'**
  String get gameValidate;

  /// No description provided for @gameErrorGettingGeolocation.
  ///
  /// In en, this message translates to:
  /// **'Error getting geolocation'**
  String get gameErrorGettingGeolocation;

  /// No description provided for @poiChapter1Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 1'**
  String get poiChapter1Name;

  /// No description provided for @poiChapter1Location.
  ///
  /// In en, this message translates to:
  /// **'Le Flon'**
  String get poiChapter1Location;

  /// No description provided for @poiChapter1Description.
  ///
  /// In en, this message translates to:
  /// **'The body of a Watchman is found in a dark alley in the lively Flon district. A witness claims to have seen a hooded figure fleeing hastily. On the ground, an old cinema ticket marked \'Montbenon\' provides the initial lead.'**
  String get poiChapter1Description;

  /// No description provided for @poiChapter2Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 2'**
  String get poiChapter2Name;

  /// No description provided for @poiChapter2Location.
  ///
  /// In en, this message translates to:
  /// **'Esplanade de Montbenon'**
  String get poiChapter2Location;

  /// No description provided for @poiChapter2Description.
  ///
  /// In en, this message translates to:
  /// **'Near the old Casino, investigators find a torn letter mentioning an unpaid debt signed with the initials \'M.C.\' Fresh footprints suggest a possible confrontation at the Saint-François Church. Here, a first suspect is identified: Michel Courvoisier, an indebted shopkeeper recently involved in disputes with the Watchman.'**
  String get poiChapter2Description;

  /// No description provided for @poiChapter3Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 3'**
  String get poiChapter3Name;

  /// No description provided for @poiChapter3Location.
  ///
  /// In en, this message translates to:
  /// **'Saint-François Church'**
  String get poiChapter3Location;

  /// No description provided for @poiChapter3Description.
  ///
  /// In en, this message translates to:
  /// **'Near the church entrance, a black notebook with the initials \'P.L.\' is discovered beside a still-warm candle. Clues within the notebook mention a secret meeting at Place de la Palud. A second suspect emerges: Pierre Lagrange, a former colleague jealous of the Watchman.'**
  String get poiChapter3Description;

  /// No description provided for @poiChapter4Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 4'**
  String get poiChapter4Name;

  /// No description provided for @poiChapter4Location.
  ///
  /// In en, this message translates to:
  /// **'Place de la Palud'**
  String get poiChapter4Location;

  /// No description provided for @poiChapter4Description.
  ///
  /// In en, this message translates to:
  /// **'The animated clock mysteriously stops exactly at the time of the crime. At the base of the fountain, a silver ring engraved with a strange symbol points to a cult active around the Cathedral. A third potential suspect, Catherine Roux, a known member of this mysterious group, becomes central to the investigation.'**
  String get poiChapter4Description;

  /// No description provided for @poiChapter5Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 5'**
  String get poiChapter5Name;

  /// No description provided for @poiChapter5Location.
  ///
  /// In en, this message translates to:
  /// **'Cathedral'**
  String get poiChapter5Location;

  /// No description provided for @poiChapter5Description.
  ///
  /// In en, this message translates to:
  /// **'A piece of fabric caught on a gargoyle indicates signs of a violent struggle. An old key engraved \'St-Maire\' found nearby points toward the neighboring castle. An anonymous letter also mentions a fourth suspect: Samuel Valais, historian and descendant of an old noble family linked to Château St-Maire.'**
  String get poiChapter5Description;

  /// No description provided for @poiChapter6Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 6'**
  String get poiChapter6Name;

  /// No description provided for @poiChapter6Location.
  ///
  /// In en, this message translates to:
  /// **'Château St-Maire'**
  String get poiChapter6Location;

  /// No description provided for @poiChapter6Description.
  ///
  /// In en, this message translates to:
  /// **'Near the castle, a bloodied knife bearing the Valais family coat of arms is discovered. Samuel Valais is seen hurriedly leaving the scene, further reinforcing suspicions. A sealed document found at the site mentions a family debt related to Palais de Rumine.'**
  String get poiChapter6Description;

  /// No description provided for @poiChapter7Name.
  ///
  /// In en, this message translates to:
  /// **'Chapter 7'**
  String get poiChapter7Name;

  /// No description provided for @poiChapter7Location.
  ///
  /// In en, this message translates to:
  /// **'Palais de Rumine'**
  String get poiChapter7Location;

  /// No description provided for @poiChapter7Description.
  ///
  /// In en, this message translates to:
  /// **'In a remote room of Palais de Rumine, an ancient painting reveals a fierce rivalry between the Valais and Courvoisier families, dating back generations. Nearby, a recently discovered confidential letter suggests Catherine Roux could be connected to this historical family feud through her own ancestors. Finally, historical records show that Pierre Lagrange had a deep interest in the Watch\'s archives, apparently attempting to hide an embarrassing past. These final revelations weave together a complex network of motives and potential suspects.'**
  String get poiChapter7Description;

  /// No description provided for @drawerShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts'**
  String get drawerShortcuts;

  /// No description provided for @drawerGoToHomeScreen.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get drawerGoToHomeScreen;

  /// No description provided for @drawerRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get drawerRestart;

  /// No description provided for @drawerValidateCurrentChapter.
  ///
  /// In en, this message translates to:
  /// **'Validate Chapter'**
  String get drawerValidateCurrentChapter;

  /// No description provided for @drawerFinishAll.
  ///
  /// In en, this message translates to:
  /// **'Finish All'**
  String get drawerFinishAll;

  /// No description provided for @endTitle.
  ///
  /// In en, this message translates to:
  /// **'Game Resolution'**
  String get endTitle;

  /// No description provided for @endSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who is the culprit?'**
  String get endSubtitle;

  /// No description provided for @endSelectFirstSuspect.
  ///
  /// In en, this message translates to:
  /// **'Please select a suspect first.'**
  String get endSelectFirstSuspect;

  /// No description provided for @endIncorrectGuess.
  ///
  /// In en, this message translates to:
  /// **'Incorrect, you have not solved the murder.'**
  String get endIncorrectGuess;

  /// No description provided for @endCorrectGuess.
  ///
  /// In en, this message translates to:
  /// **'Correct! The murderer is indeed Samuel Valais, the historian descended from an old noble family. His motive is powerful: settling an old family debt through a symbolic, vengeful, and bloody act. All clues point to him: the knife bearing family emblems found near Château St-Maire, his hurried escape, and tensions revealed through letters and documents discovered at Palais de Rumine.'**
  String get endCorrectGuess;

  /// No description provided for @endValidate.
  ///
  /// In en, this message translates to:
  /// **'Validate'**
  String get endValidate;

  /// No description provided for @endEnd.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get endEnd;

  /// No description provided for @suspectMichel.
  ///
  /// In en, this message translates to:
  /// **'Michel Courvoisier'**
  String get suspectMichel;

  /// No description provided for @suspectPierre.
  ///
  /// In en, this message translates to:
  /// **'Pierre Lagrange'**
  String get suspectPierre;

  /// No description provided for @suspectCatherine.
  ///
  /// In en, this message translates to:
  /// **'Catherine Roux'**
  String get suspectCatherine;

  /// No description provided for @suspectSamuel.
  ///
  /// In en, this message translates to:
  /// **'Samuel Valais'**
  String get suspectSamuel;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'fr': return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
