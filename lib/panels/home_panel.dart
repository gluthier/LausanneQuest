import 'package:flutter/material.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/widgets/home_buttons.dart';
import 'package:lausanne_quest/widgets/lausanne_quest_title.dart';
import 'package:lausanne_quest/widgets/switch_language.dart';
import 'package:lausanne_quest/widgets/themed_background.dart';

class HomePanel extends StatelessWidget {
  const HomePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final titleWidget = LausanneQuestTitle();

    final description = Padding(
      padding: const EdgeInsets.all(24.0),
      child: Text(
        AppLocalizations.of(context)!.homeInfo,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSecondary,
        ),
      ),
    );

    final buttonsWidget = HomeButtons();

    final switchLanguageWidget = SwitchLanguage(highContrast: true);

    return Scaffold(
      body: ThemedBackground(
        imageAsset: 'assets/lausanne_photo.png',
        darkened: 0.4,
        child:
            isLandscape
                ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(child: Center(child: titleWidget)),
                            Expanded(child: Center(child: description)),
                          ]
                      ),
                      Expanded(child: Center(child: buttonsWidget)),
                    ],
                  ),
                )
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    titleWidget,
                    const SizedBox(height: 40),
                    description,
                    const SizedBox(height: 100),
                    buttonsWidget,
                    const SizedBox(height: 100),
                    switchLanguageWidget,
                  ],
                ),
      ),
    );
  }
}
