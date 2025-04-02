import 'package:flutter/material.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import './mapbox_demo.dart';
import './demo_map.dart';

class CustomSlidingPanel extends StatelessWidget {
  const CustomSlidingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return SlidingUpPanel(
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
      body: DemoMap()
      // Center(
      //   child: MapboxDemo()
      //   // Column(
      //   //   mainAxisAlignment: MainAxisAlignment.center,
      //   //   children: <Widget>[
      //   //     const Text("This is the Widget behind the sliding panel"),
      //   //   ],
      //   // ),
      // ),
    );
  }
}