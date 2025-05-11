import 'package:flutter/material.dart';
import 'package:lausanne_quest/panels/credits_panel.dart';
import 'package:lausanne_quest/panels/rules_panel.dart';
import 'package:lausanne_quest/permission/api/permission_handler_api.dart';
import 'package:lausanne_quest/permission/bloc/permission_bloc.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';

class HomeButtons extends StatelessWidget {
  const HomeButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
              ),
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
  }
}
