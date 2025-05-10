import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/widgets/permission_button.dart';
import 'package:lausanne_quest/panels/sliding_panel.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';

class RulesPanel extends StatelessWidget {
  const RulesPanel({super.key, required this.permissionRepository});
  final PermissionRepository permissionRepository;

  static const List<Map<String, String>> _gameRules = [
    {
      'title': 'Objectif',
      'description': 'Élucidez le meurtre du Guet de Lausanne.',
    },
    {
      'title': 'Départ',
      'description': 'Dirigez vous au quartier du Flon pour démarrer le jeu.',
    },
    {
      'title': 'Points d\'intérêt',
      'description':
      'Visitez les différents lieux de la ville pour y récupérer des indices.',
    },
    {
      'title': 'Aveux, indices et preuves',
      'description':
      'L\'histoire se dévoilera au fur et à mesure des indices trouvés.',
    },
    {
      'title': 'Dénouement',
      'description':
      'Désignez le ou la coupable une fois tous les indices récupérés.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final rulesList = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 800),
        child: Scrollbar(
          child: ListView.separated(
            shrinkWrap: true,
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
                    vertical: 4.0,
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
        ),
      ),
    );

    final gpsPermissionWidget = BlocProvider<PermissionBloc>(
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
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const CustomSlidingPanel()),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.lightGreen,
                          padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Commencer",
                          style: TextStyle(fontSize: 18, color: Colors.black),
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
                  children: const [
                    Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        "Permission d'accès au GPS requise.\nVeuillez accepter pour continuer.",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 36.0),
                      child: PermissionRequestButton(
                        text: "Commencer",
                        permissionType: PermissionType.locationWhenInUse,
                      ),
                    ),
                  ],
                );
              case PermissionStatus.denied:
              case PermissionStatus.permanentlyDenied:
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text(
                        "Permission d'accès au GPS requise.\nVeuillez l'autoriser dans les options pour continuer.",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => ph.openAppSettings(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen.shade100,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 60, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Ouvrir les options",
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Déroulement du jeu'),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/lausanne_bw.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.white.withOpacity(0.8)),
          isLandscape
              ? Row(
            children: [
              Expanded(flex: 3, child: rulesList),
              const VerticalDivider(width: 1, color: Colors.black12),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(child: gpsPermissionWidget),
                ),
              ),
            ],
          )
              : Column(
            children: [Expanded(child: rulesList), gpsPermissionWidget],
          ),
        ],
      ),
    );
  }
}
