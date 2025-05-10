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

    final titleWidget = Text(
      'Lausanne\nQuest',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: Color(0xFFF7F9FC),
        fontFamily: 'Insomnia',
        letterSpacing: 1.2,
        shadows: const [
          Shadow(blurRadius: 8.0, color: Colors.black87, offset: Offset(0, 0)),
        ],
      )
    );

    final description = Padding(
        padding: const EdgeInsets.all(24.0),
        child: Text(
          'Enquêtez à travers la ville\npour résoudre le meutre du\nGuet de Lausanne.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.white,
            height: 1.5,
            shadows: const [
              Shadow(blurRadius: 12.0, color: Colors.black87, offset: Offset(0, 0)),
            ],
          )
        )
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
              backgroundColor: Theme.of(context).colorScheme.primary,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Démarrer',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              )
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
              backgroundColor: Theme.of(context).colorScheme.secondary,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Crédits',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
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
                          Expanded(child: Center(child: description)),
                          Expanded(child: Center(child: buttonsWidget)),
                        ],
                      ),
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        titleWidget,
                        // const SizedBox(height: 380),
                        description,
                        buttonsWidget,
                      ],
                    ),
          ),
        ],
      ),
    );
  }
}
