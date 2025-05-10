import 'package:flutter/material.dart';

class CreditsPanel extends StatelessWidget {
  const CreditsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final title = Text(
      'Lausanne\nQuest',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: Colors.black87,
        fontFamily: 'Insomnia',
        letterSpacing: 1.2,
      )
    );

    final description = Padding(
        padding: const EdgeInsets.all(24.0),
        child: Text(
          'Application développée dans le cadre du cours Advance Mobile Application (MA_AdMoApp) au semestre de printemps 2025, dans le cadre du Master of Science in Engineering (MSE) de la HES-SO.',
          textAlign: TextAlign.left,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.5),
        )
    );

    final contributors = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contributeurs',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          )
        ),
        SizedBox(height: 20),
        Text(
          'Simon Walther @SimWalther',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
        ),
        SizedBox(height: 10),
        Text(
          'Gabriel Luthier @gluthier',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
        ),
      ],
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Crédits'),
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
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
          Center(
            child:
                isLandscape
                    ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          title,
                          const SizedBox(height: 40),
                          description,
                        ],
                      ),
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
          // Padding(
          //   padding: const EdgeInsets.all(24.0),
          //   child:
          //       isLandscape
          //           ? Row(
          //             crossAxisAlignment: CrossAxisAlignment.start,
          //             children: [
          //               Expanded(
          //                 flex: 2,
          //                 child: Column(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     title,
          //                     const SizedBox(height: 40),
          //                     description,
          //                   ],
          //                 ),
          //               ),
          //               const SizedBox(width: 60),
          //               Expanded(flex: 1, child: contributors),
          //             ],
          //           )
          //           : Column(
          //             mainAxisAlignment: MainAxisAlignment.center,
          //             children: [
          //               title,
          //               const SizedBox(height: 40),
          //               description,
          //               const SizedBox(height: 100),
          //               contributors,
          //             ],
          //           ),
          // ),
        ],
      ),
    );
  }
}
