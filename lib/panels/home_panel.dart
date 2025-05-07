import 'package:flutter/material.dart';
import 'package:lausanne_quest/permission/api/permission_handler_api.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import '../panels/rules_panel.dart';
import '../panels/credits_panel.dart';

class HomePanel extends StatelessWidget {
  const HomePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Déroulement du jeu'),
      //   centerTitle: true,
      // ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fullscreen background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/lausanne_photo.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Dark overlay for better contrast
          Container(
            color: Colors.black.withOpacity(0.2),
          ),
          // Foreground content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Lausanne Quest',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 540), // Increased spacing
              Column(
                children: [
                  SizedBox(
                    width: 240,
                    child: ElevatedButton(
                      onPressed: () async {
                        final repo = PermissionRepository(
                          permissionAPI: PermissionHandlerAPI(),
                        );

                        final status = await repo.checkPermissionStatus(
                          PermissionType.locationWhenInUse,
                        );

                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => RulesPanel(permissionRepository: repo),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Démarrer',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: 240,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const CreditsPanel()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen.shade100,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Crédits',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
