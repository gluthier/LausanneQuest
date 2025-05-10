import 'package:flutter/material.dart';

class CreditsPanel extends StatelessWidget {
  const CreditsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final title = const Text(
      'Lausanne Quest',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.black,
        fontSize: 42,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.2,
      ),
    );

    final description = const Text(
      'Application développée dans le cadre du cours Advance Mobile Application (MA_AdMoApp) au semestre de printemps 2025, dans le cadre du Master of Science in Engineering (MSE) de la HES-SO.',
      textAlign: TextAlign.left,
      style: TextStyle(color: Colors.black, fontSize: 16, height: 1.5),
    );

    final contributors = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Contributeurs',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 20),
        Text(
          'Simon Walther @SimWalther',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
        SizedBox(height: 10),
        Text(
          'Gabriel Luthier @gluthier',
          style: TextStyle(color: Colors.black, fontSize: 18),
        ),
      ],
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
          title: const Text('Crédits'),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/lausanne_bw.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Semi-transparent overlay for readability (optional)
          Container(color: Colors.white.withOpacity(0.8)),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child:
                isLandscape
                    ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              title,
                              const SizedBox(height: 40),
                              description,
                            ],
                          ),
                        ),
                        const SizedBox(width: 60),
                        Expanded(flex: 1, child: contributors),
                      ],
                    )
                    : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        title,
                        const SizedBox(height: 40),
                        description,
                        const SizedBox(height: 100),
                        contributors,
                      ],
                    ),
          ),
        ],
      ),
    );
  }
}
