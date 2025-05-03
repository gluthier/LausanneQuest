import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import 'package:lausanne_quest/panels/sliding_panel.dart';

class RulesPanel extends StatelessWidget {
  const RulesPanel({super.key, required this.permissionRepository});

  static const List<Map<String, String>> _gameRules = [
    {
      'title': 'Objectif',
      'description': 'Élucidez le meurtre du Guet de Lausanne.',
    },
    {
      'title': 'Points d\'intérêt',
      'description': 'Visitez les différents lieux de la ville pour y récupérer des indices.',
    },
    {
      'title': 'Aveux, indices et preuves',
      'description': 'L\'histoire se dévoilera au fur et à mesure des indices trouvés.',
    },
    {
      'title': 'Dénouement',
      'description': 'Désignez le ou la coupable une fois tous les indices récupérés.',
    },
    {
      'title': 'Victoire',
      'description': 'Si vous élucidez l\'énigme, vous aurez le droit à l\'aveu du coupable.',
    },
  ];

  final PermissionRepository permissionRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Déroulement du jeu'),
        centerTitle: true,
      ),
      body: ListView.separated(
        // padding: const EdgeInsets.all(16.0),
        padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0, bottom: (321.0)),
        itemCount: _gameRules.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final rule = _gameRules[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 16.0,
              ),
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                rule['title']!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  rule['description']!,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocProvider<PermissionBloc>(
        create: (_) =>
            PermissionBloc(permissionRepository: permissionRepository),
        child: BlocListener<PermissionBloc, PermissionState>(
          listener: (context, state) {
            if (state.status == PermissionStatus.granted) {
              // Once granted, go straight to the game page
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const CustomSlidingPanel()),
                    (route) => false,
              );
            }
          },
          child: BlocBuilder<PermissionBloc, PermissionState>(
            builder: (context, state) {
              switch (state.status) {
                case PermissionStatus.loading:
                case PermissionStatus.granted:
                  return const Center(child: CircularProgressIndicator());
                case PermissionStatus.restricted:
                case PermissionStatus.limited:
                case PermissionStatus.provisional:
                case PermissionStatus.failure:
                case PermissionStatus.unknown:
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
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
                          text: "Commencer",
                          permissionType: PermissionType.locationWhenInUse,
                        ),
                      ],
                    ),
                  );
                case PermissionStatus.denied:
                case PermissionStatus.permanentlyDenied:
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: Text(
                            "Permission d'accès au GPS requise.\nVeuillez l'authoriser dans les options pour continuer.",
                            textAlign: TextAlign.center,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => ph.openAppSettings(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.lightGreen.shade100,
                            padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "Ouvrir les options",
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}
