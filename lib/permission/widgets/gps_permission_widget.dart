import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/panels/sliding_panel.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

class GpsPermissionWidget extends StatelessWidget {
  final PermissionRepository permissionRepository;

  const GpsPermissionWidget({super.key, required this.permissionRepository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PermissionBloc>(
      create: (_) => PermissionBloc(permissionRepository: permissionRepository),
      child: BlocListener<PermissionBloc, PermissionState>(
        listener: (context, state) {
          if (state.status == PermissionStatus.granted) {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const CustomSlidingPanel()),
            );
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
                        "Permission d'accès au GPS est authorisée.",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 36.0),
                      child: ElevatedButton(
                        onPressed:
                            () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const CustomSlidingPanel(),
                          ),
                        ),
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
                                  ? "Continuer"
                                  : "Commencer",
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
                        "Permission d'accès au GPS requise.\nVeuillez accepter pour continuer.",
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
                                ? "Continuer"
                                : "Commencer",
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
                        "Permission d'accès au GPS requise.\nVeuillez l'autoriser dans les options pour continuer.",
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    ElevatedButton(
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
                        "Ouvrir les options",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color:
                          Theme.of(
                            context,
                          ).colorScheme.onSecondaryContainer,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}
