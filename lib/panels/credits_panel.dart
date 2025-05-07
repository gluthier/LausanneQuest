import 'package:flutter/material.dart';

class CreditsPanel extends StatelessWidget {
  const CreditsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crédits')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Lausanne Quest',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'Application développée dans le cadre du cours Advance Mobile Application (MA_AdMoApp) au semestre de printemps 2025, dans le cadre du Master of Science in Engineering (MSE) de la HES-SO.',
              textAlign: TextAlign.left,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  height: 1.5
              ),
            ),
            const SizedBox(height: 100),
            const Text(
              'Contributeurs',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Simon Walther @SimWalther',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Gabriel Luthier @gluthier',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 18
              ),
            ),
          ],
        ),
      ),
    );
  }
}
