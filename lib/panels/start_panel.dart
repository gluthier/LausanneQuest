import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import '../panels/sliding_panel.dart';

class StartPanel extends StatelessWidget {
  const StartPanel({super.key, required this.permissionRepository});

  final PermissionRepository permissionRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explications')),
      body: BlocProvider<PermissionBloc>(
        create: (context) => PermissionBloc(permissionRepository: permissionRepository),
        child: BlocListener<PermissionBloc, PermissionState>(
          listener: (context, state) {
            if (state.status == PermissionStatus.granted) {
              // safe: runs *after* the build phase
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CustomSlidingPanel()),
              );
            }
          },
          child: BlocBuilder<PermissionBloc, PermissionState>(
            builder: (context, state) {
              switch(state.status) {
                case PermissionStatus.loading:
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                case PermissionStatus.granted:
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const CustomSlidingPanel()),
                  // );

                  return Center(
                    child: CircularProgressIndicator(),
                  );
                case PermissionStatus.denied:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Permission d'accès au GPS refusée! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.permanentlyDenied:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Permission d'accès au GPS refusée! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.restricted:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Permission d'accès au GPS restreinte! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.limited:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Permission d'accès au GPS limitée! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.provisional:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Permission d'accès au GPS provisoire! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.failure:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Erreur lors de la demande d'accès au GPS! Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
                case PermissionStatus.unknown:
                  return Center(
                    child: Column(
                      children: <Widget>[
                        Text("Veuillez acceptez les permissions pour continuer."),
                        PermissionRequestButton(text: "Commencer", permissionType: PermissionType.locationWhenInUse),
                      ],
                    ),
                  );
              }
            },
          ),
        ),
      )
    );
  }
}