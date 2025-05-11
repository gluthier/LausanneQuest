import "package:lausanne_quest/game/model/poi.dart";
import "package:latlong2/latlong.dart";

class GameRepository {
  const GameRepository();

  List<String> fetchSuspects() {
    return [
      'Michel Courvoisier',
      'Pierre Lagrange',
      'Catherine Roux',
      'Samuel Valais', // meurtrier
    ];
  }

  List<Map<String, String>> fetchGameRules() {
    return [
      {
        'title': 'Objectif',
        'description': 'Élucidez le meurtre du Guet de Lausanne.',
      },
      {
        'title': 'Départ',
        'description': 'Dirigez vous au quartier du Flon pour démarrer le jeu.',
      },
      {
        'title': 'Points d\'intérêt',
        'description':
        'Visitez les différents lieux de la ville pour y récupérer des indices.',
      },
      {
        'title': 'Aveux, indices et preuves',
        'description':
        'L\'histoire se dévoilera au fur et à mesure des indices trouvés.',
      },
      {
        'title': 'Dénouement',
        'description':
        'Désignez le ou la coupable une fois tous les indices récupérés.',
      },
    ];
  }

  List<POI> fetchPOIs() {
    return [
      POI(0, "Chapitre 1", "Le Flon", LatLng(46.520487, 6.6300153),
          "Le corps d'un veilleur du Guet est retrouvé dans une ruelle sombre du "
              "quartier animé du Flon. Un témoin affirme avoir aperçu une silhouette "
              "encapuchonnée s'enfuyant précipitamment. Au sol, un vieux billet "
              "de cinéma avec l'inscription « Montbenon » suggère la piste initiale."
      ),

      POI(1, "Chapitre 2", "Esplanade de Montbenon", LatLng(46.5200194, 6.625943),
          "Près de l'ancien Casino, les enquêteurs trouvent une lettre déchirée "
              "évoquant une dette impayée signée des initiales « M.C. ». Des "
              "empreintes de pas fraîches conduisent à une confrontation possible "
              "à l’Église Saint-François. Ici, un premier suspect est identifié : "
              "Michel Courvoisier, un commerçant endetté ayant eu récemment des "
              "démêlés avec le veilleur."
      ),

      POI(2, "Chapitre 3", "Église Saint-François", LatLng(46.5197556, 6.6333135),
          "Près de l'entrée de l'église, un carnet noir avec les initiales « P.L. » "
              "est découvert près d'une bougie encore chaude. Des indices contenu s"
              "dans le carnet mentionnent un rendez-vous secret à la Place de "
              "la Palud. Un deuxième suspect apparaît : Pierre Lagrange, un ancien "
              "collègue jaloux du veilleur."
      ),

      POI(3, "Chapitre 4", "Place de la Palud", LatLng(46.5218374, 6.6330435),
          "L'horloge animée bloque mystérieusement sur l'heure exacte du crime. "
              "Au pied de la fontaine, une bague en argent gravée d'un symbole "
              "étrange renvoie à une secte active autour de la Cathédrale. Un "
              "troisième suspect potentiel, Catherine Roux, membre connue de ce "
              "groupe mystérieux, devient centrale à l'enquête."
      ),

      POI(4, "Chapitre 5", "Cathédrale", LatLng(46.5225925, 6.6353315),
          "Un fragment de tissu accroché à une gargouille révèle des signes d'une "
              "lutte violente. Une clé ancienne gravée « St-Maire » découverte "
              "sur les lieux pointe vers le château voisin. Une lettre anonyme "
              "évoque également un quatrième suspect : Samuel Valais, historien "
              "et descendant d'une ancienne famille noble liée au Château St-Maire."
      ),

      POI(5, "Chapitre 6", "Château St-Maire", LatLng(46.5248179, 6.6356812),
          "Aux abords du château, un couteau ensanglanté portant les armoiries de "
              "la famille Valais est découvert. Samuel Valais est aperçu quittant "
              "précipitamment les lieux, renforçant ainsi les soupçons. Un "
              "document cacheté trouvé sur place évoque une dette familiale liée "
              "au Palais de Rumine."
      ),

      POI(6, "Chapitre 7", "Palais de Rumine", LatLng(46.5235105, 6.6337448),
          "Dans une salle reculée du Palais de Rumine, une peinture ancienne "
              "révèle une rivalité féroce entre les familles Valais et Courvoisier, "
              "remontant à plusieurs générations. À proximité, une lettre "
              "confidentielle découverte récemment laisse entendre que Catherine "
              "Roux pourrait être liée à cette ancienne querelle familiale par "
              "ses propres ancêtres. Enfin, un registre historique dévoile que "
              "Pierre Lagrange s'intéressait intensément aux archives du Guet, "
              "cherchant manifestement à dissimuler un passé embarrassant. Ces "
              "dernières révélations tissent un réseau complexe de mobiles et de "
              "suspects potentiels."
      )
    ];
  }
}
