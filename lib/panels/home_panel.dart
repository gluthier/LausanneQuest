import 'package:flutter/material.dart';
import 'package:lausanne_quest/permission/api/permission_handler_api.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';

import '../panels/start_panel.dart';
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
              // Title bar
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: 60),
                color: Color.fromRGBO(104, 171, 205, 1.0)
              ),
              // Text(
              //   'Une enquête à travers la ville de Lausanne',
              //   style: TextStyle(
              //     fontSize: 26,
              //     fontWeight: FontWeight.bold,
              //     color: Colors.white,
              //   ),
              // ),
              // Buttons
              Padding(
                padding: const EdgeInsets.only(bottom: 80.0),
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // Start button logic
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => StartPanel(
                                  permissionRepository: PermissionRepository(permissionAPI: PermissionHandlerAPI())
                              )
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen,
                        padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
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
                        // Credits button logic
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CreditsPanel()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightGreen.shade100,
                        padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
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
