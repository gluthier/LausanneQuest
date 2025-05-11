import 'package:flutter/material.dart';
import 'package:lausanne_quest/permission/widgets/gps_permission_widget.dart';
import 'package:lausanne_quest/widgets/rules_list.dart';
import 'package:lausanne_quest/widgets/themed_background.dart';
import 'package:lausanne_quest/permission/repository/permission_repository.dart';

class RulesPanel extends StatelessWidget {
  const RulesPanel({super.key, required this.permissionRepository});

  final PermissionRepository permissionRepository;

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final rulesList = RulesList();

    final gpsPermissionWidget =
      GpsPermissionWidget(permissionRepository: permissionRepository);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Déroulement du jeu'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
      ),
      body: ThemedBackground(
        dimmed: 0.8,
        child:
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
      ),
    );
  }
}
