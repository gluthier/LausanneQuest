import 'package:flutter/material.dart';
import 'package:lausanne_quest/panels/home_panel.dart';

class EndPanel extends StatefulWidget {
  const EndPanel({super.key});

  @override
  State<EndPanel> createState() => _EndPanelState();
}

class _EndPanelState extends State<EndPanel> {
  final List<String> suspects = ['Alice', 'Bob', 'Charlie', 'Diana'];
  final int correctIndex = 2;
  int? selectedIndex;
  String? resultMessage;
  bool hasValidated = false;

  void _selectSuspect(int index) {
    setState(() {
      selectedIndex = index;
      resultMessage = null;
      hasValidated = false;
    });
  }

  void _handleButtonPress() {
    if (!hasValidated) {
      setState(() {
        if (selectedIndex == null) {
          resultMessage = 'Veuillez sélectionner un\u00B7e suspect\u00B7e en premier.';
        } else {
          hasValidated = true;
          resultMessage = (selectedIndex == correctIndex)
              ? 'Correct! Vous avez résolu le meurtre.'
              : 'Incorrect, vous n\'avez pas résolu le meurtre.';
        }
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomePanel()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dénouement du jeu')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Qui est le\u00B7a coupable?',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: suspects.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex == index;
                  final isCorrect = index == correctIndex;
                  final showResult = hasValidated;

                  Color backgroundColor;
                  if (showResult) {
                    backgroundColor = isSelected
                        ? (isCorrect ? Colors.green : Colors.red)
                        : Colors.blueGrey[100]!;
                  } else {
                    backgroundColor =
                    isSelected ? Colors.blue.shade100 : Colors.blueGrey[100]!;
                  }

                  return GestureDetector(
                    onTap: () => _selectSuspect(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.black26,
                          width: 1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          suspects[index],
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (resultMessage != null) ...[
              Text(
                resultMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: resultMessage!.contains('Correct') ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: _handleButtonPress,
              style: ElevatedButton.styleFrom(
                backgroundColor: hasValidated
                    ? Colors.lightGreen.shade100
                    : Colors.blueAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                hasValidated ? 'Terminer' : 'Valider le choix',
                style: const TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
