import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/panels/game_panel.dart';
import 'package:lausanne_quest/permission/api/permission_handler_api.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

class GpsPermissionWidget extends StatelessWidget {
  static PermissionRepository repo = PermissionRepository(
    permissionAPI: PermissionHandlerAPI(),
  );

  const GpsPermissionWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider<PermissionBloc>(
      create: (_) => PermissionBloc(permissionRepository: repo),
      child: BlocListener<PermissionBloc, PermissionState>(
        listener: (context, state) {
          if (state.status == PermissionStatus.granted) {
            Navigator.of(context).pushNamed('/game');
          }
        },
        child: BlocBuilder<PermissionBloc, PermissionState>(
          builder: (context, state) {
            switch (state.status) {
              case PermissionStatus.loading:
                return const Center(child: CircularProgressIndicator());
              case PermissionStatus.granted:
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        AppLocalizations.of(context)!.rulesPermissionAuthorised,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 36.0),
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pushNamed('/game'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Theme.of(context).colorScheme.primary,
                          foregroundColor:
                          Theme.of(context).colorScheme.onPrimary,
                          padding: EdgeInsets.symmetric(
                            horizontal: 60,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: BlocBuilder<GameBloc, GameState>(
                          builder: (context, gameState) {
                            return Text(
                              gameState.currentIndex > 0
                                  ? AppLocalizations.of(context)!.rulesContinue
                                  : AppLocalizations.of(context)!.rulesStart,
                              style: Theme.of(
                                context,
                              ).textTheme.labelLarge?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                );
              case PermissionStatus.restricted:
              case PermissionStatus.limited:
              case PermissionStatus.provisional:
              case PermissionStatus.failure:
              case PermissionStatus.unknown:
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        AppLocalizations.of(context)!.rulesNeedPermission,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 36.0),
                      child: BlocBuilder<GameBloc, GameState>(
                        builder: (context, gameState) {
                          return PermissionRequestButton(
                            text:
                            gameState.currentIndex > 0
                                ? AppLocalizations.of(context)!.rulesContinue
                                : AppLocalizations.of(context)!.rulesStart,
                            permissionType: PermissionType.locationWhenInUse,
                          );
                        },
                      ),
                    ),
                  ],
                );
              case PermissionStatus.denied:
              case PermissionStatus.permanentlyDenied:
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        AppLocalizations.of(context)!.rulesNeedPermissionFromOptions,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Padding(
                    padding: EdgeInsets.only(bottom: 36.0),
                    child: ElevatedButton(
                        onPressed: () => ph.openAppSettings(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Theme.of(context).colorScheme.secondaryContainer,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 60,
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.rulesOpenSettings,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color:
                            Theme.of(
                              context,
                            ).colorScheme.onSecondaryContainer,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    )
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}
