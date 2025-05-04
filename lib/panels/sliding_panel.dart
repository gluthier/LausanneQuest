import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:lausanne_quest/geolocation/views/game_map_view.dart';

class CustomSlidingPanel extends StatelessWidget {
  CustomSlidingPanel({super.key});

  static const List<Map<String, String>> _pois = [
    {
      'chapter': 'Chapitre 1',
      'location': 'Le Flon',
      'latitude': '46.520487',
      'longitude': '6.6300153',
      'description':
        "Depuis 1405, le guet de la Cathédrale de Lausanne veille sur la ville,"
            "annonçant les heures de la nuit et surveillant les incendies. Cette"
            "tradition séculaire est chère aux Lausannois, qui considèrent le guet"
            "comme une figure emblématique de leur cité.\n"
        "Le guet titulaire est retrouvé mort dans le beffroi de la cathédrale. La"
            "ville est en émoi, et les autorités locales sont déterminées à élucider"
            "ce crime qui ébranle une institution vieille de plus de six siècles."
    },
    {
      'chapter': 'Chapitre 2',
      'location': 'Esplanade de Montbenon',
      'latitude': '46.5200194',
      'longitude': '6.625943',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
    {
      'chapter': 'Chapitre 3',
      'location': 'Église Saint-François',
      'latitude': '46.5197556',
      'longitude': '6.6333135',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
    {
      'chapter': 'Chapitre 4',
      'location': 'Place de la Palud',
      'latitude': '46.5218374',
      'longitude': '6.6330435',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
    {
      'chapter': 'Chapitre 5',
      'location': 'Cathédrale',
      'latitude': '46.5225925',
      'longitude': '6.6353315',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
    {
      'chapter': 'Chapitre 6',
      'location': 'Château St-Maire',
      'latitude': '46.5248179',
      'longitude': '6.6356812',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
    {
      'chapter': 'Chapitre 7',
      'location': 'Palais de Rumine',
      'latitude': '46.5235105',
      'longitude': '6.6337448',
      'description': 'Élucidez le meurtre du Guet de Lausanne.'
    },
  ];

  final List<LatLng> poiPoints = _pois.map((poi) {
    final double lat = double.parse(poi['latitude']!);
    final double lng = double.parse(poi['longitude']!);
    return LatLng(lat, lng);
  }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lausanne Quest')),
      body: SlidingUpPanel(
          panel: Center(
            child: Column(
              children: <Widget>[
                const Text('Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed non risus. Suspendisse lectus tortor, dignissim sit amet, adipiscing nec, ultricies sed, dolor. Cras elementum ultrices diam. Maecenas ligula massa, varius a, semper congue, euismod non, mi. Proin porttitor, orci nec nonummy molestie, enim est eleifend mi, non fermentum diam nisl sit amet erat. Duis semper. Duis arcu massa, scelerisque vitae, consequat in, pretium a, enim. Pellentesque congue. Ut in risus volutpat libero pharetra tempor. Cras vestibulum bibendum augue. Praesent egestas leo in pede. Praesent blandit odio eu enim. Pellentesque sed dui ut augue blandit sodales. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Aliquam nibh. Mauris ac mauris sed pede pellentesque fermentum. Maecenas adipiscing ante non diam sodales hendrerit. '),
              ],
            ),
          ),
          collapsed: Container(
            color: Colors.blueGrey,
            child: Center(
              child: Text(
                "Chapitre 1",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
          body: GameMap(poiPoints: poiPoints)
      )
    );
  }
}