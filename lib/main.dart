import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/game/repository/game_repository.dart';
import 'package:lausanne_quest/l10n/local_cubit.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/panels/credits_panel.dart';
import 'package:lausanne_quest/panels/end_panel.dart';
import 'package:lausanne_quest/panels/rules_panel.dart';
import 'package:lausanne_quest/panels/game_panel.dart';
import 'panels/home_panel.dart';

Future main() async {
  // To load the .env file contents into dotenv.
  // await dotenv.load(fileName: ".env");

  final gameRepository = GameRepository();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GameBloc(gameRepository: gameRepository)),
        BlocProvider(create: (_) => LocaleCubit()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final ThemeData colorTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1062C2),
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F9FC),
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 58,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
      bodySmall: TextStyle(fontSize: 16, color: Colors.black87),
      labelLarge: TextStyle(fontSize: 18, color: Colors.black54),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black87,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(fontSize: 22, color: Colors.black87),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    context.read<GameBloc>().add(InitializeGame(context));

    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return MaterialApp(
          title: 'Lausanne Quest',
          theme: colorTheme,
          debugShowCheckedModeBanner: false,
          locale: locale,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [
            Locale('en'), // English
            Locale('fr'), // Français
          ],
          initialRoute: '/',
          routes: {
            '/': (context) => const HomePanel(),
            '/rules': (context) => const RulesPanel(),
            '/credits': (context) => const CreditsPanel(),
            '/game': (context) => const GamePanel(),
            '/end': (context) => const EndPanel(),
          },
        );
      },
    );
  }
}
