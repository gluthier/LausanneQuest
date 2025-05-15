// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get homeInfo => 'Enquêtez à travers la ville\n pour résoudre le meutre du\n Guet de Lausanne.';

  @override
  String get homeStart => 'Commencer';

  @override
  String get homeCredits => 'Crédits';

  @override
  String get homeEnglish => 'Anglais';

  @override
  String get homeFrench => 'Français';

  @override
  String get creditsTitle => 'Crédits';

  @override
  String get creditsInfo => 'Application développée dans le cadre du cours Advance Mobile Application au semestre de printemps 2025, dans le cadre du Master of Science in Engineering de la HES-SO.';

  @override
  String get creditsContributorsLabel => 'Contributeurs';

  @override
  String get creditsSimon => 'Simon Walther @SimWalther';

  @override
  String get creditsGabriel => 'Gabriel Luthier @gluthier';

  @override
  String get rulesTitle => 'Déroulement du jeu';

  @override
  String get rule1Title => 'Objectif';

  @override
  String get rule1Description => 'Élucidez le meurtre du Guet de Lausanne.';

  @override
  String get rule2Title => 'Départ';

  @override
  String get rule2Description => 'Dirigez vous au quartier du Flon pour démarrer le jeu.';

  @override
  String get rule3Title => 'Points d\'intérêt';

  @override
  String get rule3Description => 'Visitez les différents lieux de la ville pour y récupérer des indices.';

  @override
  String get rule4Title => 'Aveux, indices et preuves';

  @override
  String get rule4Description => 'L\'histoire se dévoilera au fur et à mesure des indices trouvés.';

  @override
  String get rule5Title => 'Dénouement';

  @override
  String get rule5Description => 'Désignez le ou la coupable une fois tous les indices récupérés.';

  @override
  String get rulesPermissionAuthorised => 'Permission d\'accès au GPS est authorisée.';

  @override
  String get rulesContinue => 'Continuer';

  @override
  String get rulesStart => 'Commencer';

  @override
  String get rulesNeedPermission => 'Permission d\'accès au GPS requise.\nVeuillez accepter pour continuer.';

  @override
  String get rulesNeedPermissionFromOptions => 'Permission d\'accès au GPS requise.\nVeuillez l\'autoriser dans les options pour continuer.';

  @override
  String get rulesOpenSettings => 'Ouvrir les options';

  @override
  String get gameTitle => 'Lausanne Quest';

  @override
  String get gameReachPOIMessage => 'Atteignez le point d\'intérêt pour découvrir les indices.';

  @override
  String get gameValidate => 'Valider';

  @override
  String get gameErrorGettingGeolocation => 'Géolocalisation impossible';

  @override
  String get poiChapter1Name => 'Chapitre 1';

  @override
  String get poiChapter1Location => 'Le Flon';

  @override
  String get poiChapter1Description => 'Le corps d\'un veilleur du Guet est retrouvé dans une ruelle sombre du quartier animé du Flon. Un témoin affirme avoir aperçu une silhouette encapuchonnée s\'enfuyant précipitamment. Au sol, un vieux billet de cinéma avec l\'inscription « Montbenon » suggère la piste initiale.';

  @override
  String get poiChapter2Name => 'Chapitre 2';

  @override
  String get poiChapter2Location => 'Esplanade de Montbenon';

  @override
  String get poiChapter2Description => 'Près de l\'ancien Casino, les enquêteurs trouvent une lettre déchirée évoquant une dette impayée signée des initiales « M.C. ». Des empreintes de pas fraîches conduisent à une confrontation possible à l’Église Saint-François. Ici, un premier suspect est identifié : Michel Courvoisier, un commerçant endetté ayant eu récemment des démêlés avec le veilleur.';

  @override
  String get poiChapter3Name => 'Chapitre 3';

  @override
  String get poiChapter3Location => 'Église Saint-François';

  @override
  String get poiChapter3Description => 'Près de l\'entrée de l\'église, un carnet noir avec les initiales « P.L. » est découvert près d\'une bougie encore chaude. Des indices contenus dans le carnet mentionnent un rendez-vous secret à la Place de la Palud. Un deuxième suspect apparaît : Pierre Lagrange, un ancien collègue jaloux du veilleur.';

  @override
  String get poiChapter4Name => 'Chapitre 4';

  @override
  String get poiChapter4Location => 'Place de la Palud';

  @override
  String get poiChapter4Description => 'L\'horloge animée bloque mystérieusement sur l\'heure exacte du crime. Au pied de la fontaine, une bague en argent gravée d\'un symbole étrange renvoie à une secte active autour de la Cathédrale. Un troisième suspect potentiel, Catherine Roux, membre connue de ce groupe mystérieux, devient centrale à l\'enquête.';

  @override
  String get poiChapter5Name => 'Chapitre 5';

  @override
  String get poiChapter5Location => 'Cathédrale';

  @override
  String get poiChapter5Description => 'Un fragment de tissu accroché à une gargouille révèle des signes d\'une lutte violente. Une clé ancienne gravée « St-Maire » découverte sur les lieux pointe vers le château voisin. Une lettre anonyme évoque également un quatrième suspect : Samuel Valais, historien et descendant d\'une ancienne famille noble liée au Château St-Maire.';

  @override
  String get poiChapter6Name => 'Chapitre 6';

  @override
  String get poiChapter6Location => 'Château St-Maire';

  @override
  String get poiChapter6Description => 'Aux abords du château, un couteau ensanglanté portant les armoiries de la famille Valais est découvert. Samuel Valais est aperçu quittant précipitamment les lieux, renforçant ainsi les soupçons. Un document cacheté trouvé sur place évoque une dette familiale liée au Palais de Rumine.';

  @override
  String get poiChapter7Name => 'Chapitre 7';

  @override
  String get poiChapter7Location => 'Palais de Rumine';

  @override
  String get poiChapter7Description => 'Dans une salle reculée du Palais de Rumine, une peinture ancienne révèle une rivalité féroce entre les familles Valais et Courvoisier, remontant à plusieurs générations. À proximité, une lettre confidentielle découverte récemment laisse entendre que Catherine Roux pourrait être liée à cette ancienne querelle familiale par ses propres ancêtres. Enfin, un registre historique dévoile que Pierre Lagrange s\'intéressait intensément aux archives du Guet, cherchant manifestement à dissimuler un passé embarrassant. Ces dernières révélations tissent un réseau complexe de mobiles et de suspects potentiels.';

  @override
  String get drawerShortcuts => 'Raccourcis';

  @override
  String get drawerGoToHomeScreen => 'Aller à l\'accueil';

  @override
  String get drawerRestart => 'Recommencer';

  @override
  String get drawerValidateCurrentChapter => 'Valider le chapitre';

  @override
  String get drawerFinishAll => 'Tout terminer';

  @override
  String get endTitle => 'Dénouement du jeu';

  @override
  String get endSubtitle => 'Qui est le ou la coupable?';

  @override
  String get endSelectFirstSuspect => 'Veuillez sélectionner un·e suspect·e en premier.';

  @override
  String get endIncorrectGuess => 'Incorrect, vous n\'avez pas résolu le meurtre.';

  @override
  String get endCorrectGuess => 'Correct! Le meurtrier est bien Samuel Valais, l\'historien descendant de l\'ancienne famille noble. Son mobile est puissant : régler une vieille dette familiale à travers un acte symbolique, vengeur et sanglant. Tous les indices convergent vers lui : le couteau aux armoiries familiales retrouvé près du Château St-Maire, sa fuite précipitée, et les tensions évoquées par les lettres et documents retrouvés au Palais de Rumine.';

  @override
  String get endValidate => 'Valider';

  @override
  String get endEnd => 'Terminer';

  @override
  String get suspectMichel => 'Michel Courvoisier';

  @override
  String get suspectPierre => 'Pierre Lagrange';

  @override
  String get suspectCatherine => 'Catherine Roux';

  @override
  String get suspectSamuel => 'Samuel Valais';
}
