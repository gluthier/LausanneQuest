import "package:lausanne_quest/game/model/poi.dart";
import "package:latlong2/latlong.dart";

class GameRepository {
  List<POI> fetchPOIs() {
    return [
      POI(0, "Chapitre 1", "Le Flon", LatLng(46.520487, 6.6300153),
          "Depuis 1405, le guet de la Cathédrale de Lausanne veille sur la ville,"
              "annonçant les heures de la nuit et surveillant les incendies. Cette"
              "tradition séculaire est chère aux Lausannois, qui considèrent le guet"
              "comme une figure emblématique de leur cité.\nLe guet titulaire est retrouvé mort dans le beffroi de la cathédrale. La"
              "ville est en émoi, et les autorités locales sont déterminées à élucider"
              "ce crime qui ébranle une institution vieille de plus de six siècles."),

      POI(1, "Chapitre 2", "Esplanade de Montbenon", LatLng(46.5200194, 6.625943),
          "Élucidez le meurtre du Guet de Lausanne."),

      POI(2, "Chapitre 3", "Église Saint-François", LatLng(46.5197556, 6.6333135),
          "Élucidez le meurtre du Guet de Lausanne."),

      POI(3, "Chapitre 4", "Place de la Palud", LatLng(46.5218374, 6.6330435),
          "Élucidez le meurtre du Guet de Lausanne."),

      POI(4, "Chapitre 5", "Cathédrale", LatLng(46.5225925, 6.6353315),
          "Élucidez le meurtre du Guet de Lausanne."),

      POI(5, "Chapitre 6", "Château St-Maire", LatLng(46.5248179, 6.6356812),
          "Élucidez le meurtre du Guet de Lausanne."),

      POI(6, "Chapitre 7", "Palais de Rumine", LatLng(46.5235105, 6.6337448),
          "Élucidez le meurtre du Guet de Lausanne.")
    ];
  }
}
