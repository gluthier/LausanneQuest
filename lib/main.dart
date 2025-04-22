import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lausanne_quest/geolocation/geolocation_api/geolocation_geolocator_api.dart';
import 'package:lausanne_quest/geolocation/repository/geolocation_repository.dart';

import 'panels/home_panel.dart';

Future main() async {
  // To load the .env file contents into dotenv.
  // await dotenv.load(fileName: ".env");

  runApp(MyApp(
    geolocationRepository: GeolocationRepository(
        geolocationAPI: GeolocationGeolocatorAPI(accuracy: GeolocationAccuracy.high, distanceFilter: 50)
    ),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.geolocationRepository});

  final GeolocationRepository geolocationRepository;

  @override
  State<MyApp> createState() => _AppState();
}

class _AppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: widget.geolocationRepository,
      child: MaterialApp(
        title: 'Lausanne Quest',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const MyHomePage(title: 'Lausanne Quest'),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: HomePanel(),
    );
  }
}