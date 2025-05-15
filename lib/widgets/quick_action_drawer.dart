import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/panels/end_panel.dart';
import 'package:lausanne_quest/panels/home_panel.dart';
import 'package:lausanne_quest/panels/game_panel.dart';
import 'package:lausanne_quest/widgets/switch_language.dart';

class QuickActionDrawer extends StatelessWidget {
  const QuickActionDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.drawerShortcuts,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: Text(
                    AppLocalizations.of(context)!.drawerGoToHomeScreen,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    context.read<GameBloc>().add(const ResetGame());
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const HomePanel()),
                      ModalRoute.withName('/'),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.autorenew),
                  title: Text(AppLocalizations.of(context)!.drawerRestart),
                  onTap: () {
                    Navigator.pop(context);
                    context.read<GameBloc>().add(const ResetGame());

                    final currentRoute = ModalRoute.of(context)?.settings.name;
                    if (currentRoute == '/end') {
                      Navigator.pop(context);
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.next_plan_outlined),
                  title: Text(
                    AppLocalizations.of(context)!.drawerValidateCurrentChapter,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    GameBloc bloc = context.read<GameBloc>();
                    int currentIndex = bloc.state.currentIndex;

                    if (currentIndex >= bloc.state.POIs.length - 1) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Navigator.of(context).pushNamed('/end');
                      });
                    } else {
                      bloc.add(POI_IsVisited(currentIndex));
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.skip_next),
                  title: Text(AppLocalizations.of(context)!.drawerFinishAll),
                  onTap: () {
                    Navigator.pop(context);
                    context.read<GameBloc>().add(const FinishAllPOIs());
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      Navigator.of(context).pushNamed('/end');
                    });
                  },
                ),
              ],
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                child: const SwitchLanguage(), // Your toggle widget
              ),
            ],
          ),
        ],
      ),
    );
  }
}
