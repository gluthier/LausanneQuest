import 'package:flutter/material.dart';

class LausanneQuestTitle extends StatelessWidget {
  final bool isBlackText;

  const LausanneQuestTitle({super.key, this.isBlackText = false});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Column(
      children: [
        isLandscape ? const SizedBox(height: 40) : const SizedBox(height: 0),
        Text(
          'Lausanne',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color:
                isBlackText
                    ? Colors.black87
                    : Theme.of(context).colorScheme.onSecondary,
            fontFamily: 'Insomnia',
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Quest',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Color.fromARGB(255, 255, 0, 0),
            fontFamily: 'Insomnia',
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
