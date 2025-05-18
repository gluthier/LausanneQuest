import 'package:flutter/material.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/widgets/lausanne_quest_title.dart';
import 'package:lausanne_quest/widgets/themed_background.dart';

class CreditsPanel extends StatelessWidget {
  const CreditsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final title = LausanneQuestTitle(isBlackText: true);

    final description = Padding(
      padding: const EdgeInsets.all(24.0),
      child: Text(
        AppLocalizations.of(context)!.creditsInfo,
        textAlign: TextAlign.left,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
      ),
    );

    final contributors = Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AppLocalizations.of(context)!.creditsContributorsLabel,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          AppLocalizations.of(context)!.creditsSimon,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
        ),
        SizedBox(height: 10),
        Text(
          AppLocalizations.of(context)!.creditsGabriel,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
        ),
      ],
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.creditsTitle),
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body: ThemedBackground(
        dimmed: 0.8,
        child: Center(
          child:
              isLandscape
                  ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(  // wrap left column too
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              title,
                              description,
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 40),
                              Center(child: contributors),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      title,
                      const SizedBox(height: 40),
                      description,
                      const SizedBox(height: 100),
                      contributors,
                    ],
                  ),
        ),
      ),
    );
  }
}
