import 'package:flutter/material.dart';
import 'package:lausanne_quest/panels/sliding_panel.dart';

/// A page that displays the rules of the game in a clean, scrollable list.
class RulesPage extends StatelessWidget {
  const RulesPage({Key? key}) : super(key: key);

  static const List<Map<String, String>> _gameRules = [
    {
      'title': 'Objectif',
      'description': 'Élucidez le meurtre du Guet de Lausanne.',
    },
    {
      'title': 'Points d\'intérêt',
      'description': 'Découvrez les morceaux de l\'histoire en visitant tous les points d\'intérêt.'
    },
    {
      'title': 'Déroulement',
      'description': 'Une fois arrivé physiquement sur un point d\'intérêt, l\'histoire associée de dévoilera.',
    },
    {
      'title': 'Élucidation',
      'description': 'Élucidez l\'énigme une fois tous les indices découverts.',
    },
    {
      'title': 'Victoire',
      'description': 'Découvrez l\'aveu du coupable si vous avez trouvé juste.',
    },
  ];

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Règles de jeu'),
      centerTitle: true,
    ),
    body: ListView.separated(
      padding: const EdgeInsets.all(16.0),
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
    bottomNavigationBar: Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
                builder: (_) => const CustomSlidingPanel()),
          );
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          "Commencer",
          style: TextStyle(fontSize: 18),
        ),
      ),
    ),
  );
}
}
