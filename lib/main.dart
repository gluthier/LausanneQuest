import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/repository/game_repository.dart';
import 'panels/home_panel.dart';

Future main() async {
  // To load the .env file contents into dotenv.
  await dotenv.load(fileName: ".env");

  final gameRepository = GameRepository();

  // runApp(MyApp());
  runApp(
    BlocProvider(
      create: (_) => GameBloc(gameRepository: gameRepository),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lausanne Quest',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePanel(),
    );
  }
}