import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import '../panels/rules_panel.dart';

class PermissionsPanel extends StatelessWidget {
  const PermissionsPanel({super.key, required this.permissionRepository});

  final PermissionRepository permissionRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GPS permissions'),
        centerTitle: true,
      ),
      body: BlocProvider<PermissionBloc>(
        create: (_) =>
            PermissionBloc(permissionRepository: permissionRepository),
        child: BlocListener<PermissionBloc, PermissionState>(
          listener: (context, state) {
            if (state.status == PermissionStatus.granted) {
              // Once granted, go straight to the rules page
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const RulesPage()),
                    (route) => false,
              );
            }
          },
          child: BlocBuilder<PermissionBloc, PermissionState>(
            builder: (context, state) {
              switch (state.status) {
                case PermissionStatus.loading:
                  return const Center(child: CircularProgressIndicator());
                case PermissionStatus.denied:
                case PermissionStatus.permanentlyDenied:
                case PermissionStatus.restricted:
                case PermissionStatus.limited:
                case PermissionStatus.provisional:
                case PermissionStatus.failure:
                case PermissionStatus.unknown:
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Permission d'accès au GPS requise.\nVeuillez accepter pour continuer.",
                            textAlign: TextAlign.center,
                          ),
                        ),
                        PermissionRequestButton(
                          text: "Demander la permission",
                          permissionType: PermissionType.locationWhenInUse,
                        ),
                      ],
                    ),
                  );
                case PermissionStatus.granted:
                // while navigating...
                  return const Center(child: CircularProgressIndicator());
              }
            },
          ),
        ),
      ),
    );
  }
}
