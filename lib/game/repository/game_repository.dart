import "package:lausanne_quest/game/model/poi.dart";
import "package:latlong2/latlong.dart";
import "package:lausanne_quest/l10n/app_localizations.dart";

class GameRepository {
  const GameRepository();

  List<String> fetchSuspects(context) {
    return [
      AppLocalizations.of(context)!.suspectMichel,
      AppLocalizations.of(context)!.suspectPierre,
      AppLocalizations.of(context)!.suspectCatherine,
      AppLocalizations.of(context)!.suspectSamuel, // meurtrier
    ];
  }

  List<Map<String, String>> fetchGameRules(context) {
    return [
      {
        'title': AppLocalizations.of(context)!.rule1Title,
        'description': AppLocalizations.of(context)!.rule1Description,
      },
      {
        'title': AppLocalizations.of(context)!.rule2Title,
        'description': AppLocalizations.of(context)!.rule2Description,
      },
      {
        'title': AppLocalizations.of(context)!.rule3Title,
        'description': AppLocalizations.of(context)!.rule3Description,
      },
      {
        'title': AppLocalizations.of(context)!.rule4Title,
        'description': AppLocalizations.of(context)!.rule4Description,
      },
      {
        'title': AppLocalizations.of(context)!.rule5Title,
        'description': AppLocalizations.of(context)!.rule5Description,
      },
    ];
  }

  List<POI> fetchPOIs(context) {
    if (context == null || AppLocalizations.of(context) == null) {
      return [];
    }

    return [
      POI(0,
          AppLocalizations.of(context)!.poiChapter1Name,
          AppLocalizations.of(context)!.poiChapter1Location,
          LatLng(46.520487, 6.6300153),
          AppLocalizations.of(context)!.poiChapter1Description
      ),

      POI(1,
          AppLocalizations.of(context)!.poiChapter2Name,
          AppLocalizations.of(context)!.poiChapter2Location,
          LatLng(46.5200194, 6.625943),
          AppLocalizations.of(context)!.poiChapter2Description
      ),

      POI(2,
          AppLocalizations.of(context)!.poiChapter3Name,
          AppLocalizations.of(context)!.poiChapter3Location,
          LatLng(46.5197556, 6.6333135),
          AppLocalizations.of(context)!.poiChapter3Description
      ),

      POI(3,
          AppLocalizations.of(context)!.poiChapter4Name,
          AppLocalizations.of(context)!.poiChapter4Location,
          LatLng(46.5218374, 6.6330435),
          AppLocalizations.of(context)!.poiChapter4Description
      ),

      POI(4,
          AppLocalizations.of(context)!.poiChapter5Name,
          AppLocalizations.of(context)!.poiChapter5Location,
          LatLng(46.5225925, 6.6353315),
          AppLocalizations.of(context)!.poiChapter5Description
      ),

      POI(5,
          AppLocalizations.of(context)!.poiChapter6Name,
          AppLocalizations.of(context)!.poiChapter6Location,
          LatLng(46.5248179, 6.6356812),
          AppLocalizations.of(context)!.poiChapter6Description
      ),

      POI(6,
          AppLocalizations.of(context)!.poiChapter7Name,
          AppLocalizations.of(context)!.poiChapter7Location,
          LatLng(46.5235105, 6.6337448),
          AppLocalizations.of(context)!.poiChapter7Description
      ),
    ];
  }
}
