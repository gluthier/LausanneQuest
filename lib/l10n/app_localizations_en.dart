// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeInfo => 'Investigate across the city\n to solve the murder of the\n Lausanne Watchman.';

  @override
  String get homeStart => 'Start';

  @override
  String get homeCredits => 'Credits';

  @override
  String get homeEnglish => 'English';

  @override
  String get homeFrench => 'French';

  @override
  String get creditsTitle => 'Credits';

  @override
  String get creditsInfo => 'Application developed as part of the Advanced Mobile Application course in the spring semester of 2025, within the framework of the Master of Science in Engineering at HES-SO.';

  @override
  String get creditsContributorsLabel => 'Contributors';

  @override
  String get creditsSimon => 'Simon Walther @SimWalther';

  @override
  String get creditsGabriel => 'Gabriel Luthier @gluthier';

  @override
  String get rulesTitle => 'Game Overview';

  @override
  String get rule1Title => 'Objective';

  @override
  String get rule1Description => 'Solve the murder of the Lausanne Watchman.';

  @override
  String get rule2Title => 'Start';

  @override
  String get rule2Description => 'Head to the Flon district to start the game.';

  @override
  String get rule3Title => 'Points of Interest';

  @override
  String get rule3Description => 'Visit different locations in the city to gather clues.';

  @override
  String get rule4Title => 'Confessions, Clues, and Evidence';

  @override
  String get rule4Description => 'The story will unfold progressively as you find clues.';

  @override
  String get rule5Title => 'Resolution';

  @override
  String get rule5Description => 'Identify the culprit once all clues have been gathered.';

  @override
  String get rulesPermissionAuthorised => 'GPS access permission granted.';

  @override
  String get rulesContinue => 'Continue';

  @override
  String get rulesStart => 'Start';

  @override
  String get rulesNeedPermission => 'GPS access permission required.\nPlease accept to continue.';

  @override
  String get rulesNeedPermissionFromOptions => 'GPS access permission required.\nPlease enable it in settings to continue.';

  @override
  String get rulesOpenSettings => 'Open Settings';

  @override
  String get gameTitle => 'Lausanne Quest';

  @override
  String get gameReachPOIMessage => 'Reach the point of interest to discover clues.';

  @override
  String get gameValidate => 'Validate';

  @override
  String get gameErrorGettingGeolocation => 'Error getting geolocation';

  @override
  String get poiChapter1Name => 'Chapter 1';

  @override
  String get poiChapter1Location => 'Le Flon';

  @override
  String get poiChapter1Description => 'The body of a Watchman is found in a dark alley in the lively Flon district. A witness claims to have seen a hooded figure fleeing hastily. On the ground, an old cinema ticket marked \'Montbenon\' provides the initial lead.';

  @override
  String get poiChapter2Name => 'Chapter 2';

  @override
  String get poiChapter2Location => 'Esplanade de Montbenon';

  @override
  String get poiChapter2Description => 'Near the old Casino, investigators find a torn letter mentioning an unpaid debt signed with the initials \'M.C.\' Fresh footprints suggest a possible confrontation at the Saint-François Church. Here, a first suspect is identified: Michel Courvoisier, an indebted shopkeeper recently involved in disputes with the Watchman.';

  @override
  String get poiChapter3Name => 'Chapter 3';

  @override
  String get poiChapter3Location => 'Saint-François Church';

  @override
  String get poiChapter3Description => 'Near the church entrance, a black notebook with the initials \'P.L.\' is discovered beside a still-warm candle. Clues within the notebook mention a secret meeting at Place de la Palud. A second suspect emerges: Pierre Lagrange, a former colleague jealous of the Watchman.';

  @override
  String get poiChapter4Name => 'Chapter 4';

  @override
  String get poiChapter4Location => 'Place de la Palud';

  @override
  String get poiChapter4Description => 'The animated clock mysteriously stops exactly at the time of the crime. At the base of the fountain, a silver ring engraved with a strange symbol points to a cult active around the Cathedral. A third potential suspect, Catherine Roux, a known member of this mysterious group, becomes central to the investigation.';

  @override
  String get poiChapter5Name => 'Chapter 5';

  @override
  String get poiChapter5Location => 'Cathedral';

  @override
  String get poiChapter5Description => 'A piece of fabric caught on a gargoyle indicates signs of a violent struggle. An old key engraved \'St-Maire\' found nearby points toward the neighboring castle. An anonymous letter also mentions a fourth suspect: Samuel Valais, historian and descendant of an old noble family linked to Château St-Maire.';

  @override
  String get poiChapter6Name => 'Chapter 6';

  @override
  String get poiChapter6Location => 'Château St-Maire';

  @override
  String get poiChapter6Description => 'Near the castle, a bloodied knife bearing the Valais family coat of arms is discovered. Samuel Valais is seen hurriedly leaving the scene, further reinforcing suspicions. A sealed document found at the site mentions a family debt related to Palais de Rumine.';

  @override
  String get poiChapter7Name => 'Chapter 7';

  @override
  String get poiChapter7Location => 'Palais de Rumine';

  @override
  String get poiChapter7Description => 'In a remote room of Palais de Rumine, an ancient painting reveals a fierce rivalry between the Valais and Courvoisier families, dating back generations. Nearby, a recently discovered confidential letter suggests Catherine Roux could be connected to this historical family feud through her own ancestors. Finally, historical records show that Pierre Lagrange had a deep interest in the Watch\'s archives, apparently attempting to hide an embarrassing past. These final revelations weave together a complex network of motives and potential suspects.';

  @override
  String get drawerShortcuts => 'Shortcuts';

  @override
  String get drawerGoToHomeScreen => 'Go to Home';

  @override
  String get drawerRestart => 'Restart';

  @override
  String get drawerValidateCurrentChapter => 'Validate Chapter';

  @override
  String get drawerFinishAll => 'Finish All';

  @override
  String get endTitle => 'Game Resolution';

  @override
  String get endSubtitle => 'Who is the culprit?';

  @override
  String get endSelectFirstSuspect => 'Please select a suspect first.';

  @override
  String get endIncorrectGuess => 'Incorrect, you have not solved the murder.';

  @override
  String get endCorrectGuess => 'Correct! The murderer is indeed Samuel Valais, the historian descended from an old noble family. His motive is powerful: settling an old family debt through a symbolic, vengeful, and bloody act. All clues point to him: the knife bearing family emblems found near Château St-Maire, his hurried escape, and tensions revealed through letters and documents discovered at Palais de Rumine.';

  @override
  String get endValidate => 'Validate';

  @override
  String get endEnd => 'Finish';

  @override
  String get suspectMichel => 'Michel Courvoisier';

  @override
  String get suspectPierre => 'Pierre Lagrange';

  @override
  String get suspectCatherine => 'Catherine Roux';

  @override
  String get suspectSamuel => 'Samuel Valais';
}
