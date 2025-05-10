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
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final titleWidget = const Text(
      'Lausanne\nQuest',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 64,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
    );

    final buttonsWidget = Column(
      mainAxisSize: MainAxisSize.min,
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
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const CreditsPanel()));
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
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/lausanne_photo.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.2)),
          Center(
            child:
                isLandscape
                    ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Center(child: titleWidget)),
                          Expanded(child: Center(child: buttonsWidget)),
                        ],
                      ),
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        titleWidget,
                        const SizedBox(height: 380),
                        buttonsWidget,
                      ],
                    ),
          ),
        ],
      ),
    );
  }
}
