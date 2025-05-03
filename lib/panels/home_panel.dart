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
      body: Stack(
        children: [
          // Background image
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/lausanne_photo.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Overlay content
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: 60),
                color: Color.fromRGBO(104, 171, 205, 1.0),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 80.0),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        // Instantiate your repo
                        final repo = PermissionRepository(
                          permissionAPI: PermissionHandlerAPI(),
                        );
                        // Check current status
                        final status = await repo.checkPermissionStatus(
                            PermissionType.locationWhenInUse);

                        if (status.permissionStatus == PermissionStatus.granted) {
                          // Already granted → show rules
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  RulesPanel(permissionRepository: repo),
                            ),
                          );
                        } else {
                          // Not yet granted → ask for permission
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => RulesPanel(
                                permissionRepository: repo,
                              ),
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        padding:
                        EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Démarrer',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const CreditsPanel()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen.shade100,
                        padding:
                        EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Crédits',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
