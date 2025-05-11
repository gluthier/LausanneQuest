import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/game/bloc/game_bloc.dart';
import 'package:lausanne_quest/panels/home_panel.dart';
import 'package:lausanne_quest/widgets/quick_action_drawer.dart';
import 'package:lausanne_quest/widgets/themed_background.dart';

class EndPanel extends StatefulWidget {
  const EndPanel({super.key});

  @override
  State<EndPanel> createState() => _EndPanelState();
}

class _EndPanelState extends State<EndPanel> {
  final int correctIndex = 3;
  int? selectedIndex;
  String? resultMessage;
  bool hasValidated = false;
  bool hasValidatedAndIsCorrect = false;

  void _selectSuspect(int index) {
    setState(() {
      selectedIndex = index;
      resultMessage = null;
      hasValidated = false;
      hasValidatedAndIsCorrect = false;
    });
  }

  void _handleButtonPress() {
    if (!hasValidated) {
      setState(() {
        if (selectedIndex == null) {
          resultMessage =
              'Veuillez sélectionner un\u00B7e suspect\u00B7e en premier.';
        } else {
          hasValidated = true;
          hasValidatedAndIsCorrect = (selectedIndex == correctIndex);
          resultMessage =
              hasValidatedAndIsCorrect
                  ? 'Correct! Le meurtrier est bien Samuel Valais, l\'historien '
                      'descendant de l\'ancienne famille noble. Son mobile est puissant : '
                      'régler une vieille dette familiale à travers un acte symbolique, '
                      'vengeur et sanglant. Tous les indices convergent vers lui : le '
                      'couteau aux armoiries familiales retrouvé près du Château St-Maire, '
                      'sa fuite précipitée, et les tensions évoquées par les lettres et '
                      'documents retrouvés au Palais de Rumine.'
                  : 'Incorrect, vous n\'avez pas résolu le meurtre.';
        }
      });
    } else if (hasValidatedAndIsCorrect) {
      context.read<GameBloc>().add(const ResetGame());
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomePanel()));
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> suspects = context.read<GameBloc>().getSuspects();

    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    final grid = SizedBox(
      height: 320, // Fixed height regardless of selection
      child: GridView.builder(
        itemCount: suspects.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2.2,
        ),
        itemBuilder: (context, index) {
          final isSelected = selectedIndex == index;
          final isCorrect = index == correctIndex;
          final showResult = hasValidated;

          Color backgroundColor;
          if (showResult) {
            backgroundColor =
                isSelected
                    ? (isCorrect
                        ? Colors.green
                        : Theme.of(context).colorScheme.error)
                    : Theme.of(context).colorScheme.surfaceContainerHighest;
          } else {
            backgroundColor =
                isSelected
                    ? Theme.of(context).colorScheme.primaryContainer
                    : Theme.of(context).colorScheme.surfaceContainerHighest;
            ;
          }

          return GestureDetector(
            onTap: () => _selectSuspect(index),
            child: Container(
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  suspects[index],
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
          );
        },
      ),
    );

    final validationPanel = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (resultMessage != null) ...[
          Text(
            resultMessage!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color:
                  resultMessage!.contains('Correct')
                      ? Theme.of(context).colorScheme.secondary
                      : Theme.of(context).colorScheme.error,
            ),
          ),
          const SizedBox(height: 24),
        ],
        ElevatedButton(
          onPressed: _handleButtonPress,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                hasValidated
                    ? Theme.of(context).colorScheme.secondary
                    : Theme.of(context).colorScheme.primary,
            padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            hasValidated ? 'Terminer' : 'Valider le choix',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
      ],
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Dénouement du jeu'),
        backgroundColor: Colors.transparent,
      ),
      endDrawer: QuickActionDrawer(),
      body: ThemedBackground(
        dimmed: 0.8,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child:
              isLandscape
                  ? Row(
                    children: [
                      Expanded(flex: 3, child: grid),
                      const VerticalDivider(width: 32),
                      Expanded(flex: 2, child: validationPanel),
                    ],
                  )
                  : Column(
                    children: [
                      const SizedBox(height: 16),
                      Padding(
                        padding: EdgeInsets.only(
                          top:
                              MediaQuery.of(context).padding.top +
                              kToolbarHeight +
                              8,
                          bottom: 20,
                        ),
                        child: Text(
                          'Qui est le ou la coupable?',
                          style: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onBackground,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      grid,
                      if (resultMessage != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          resultMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color:
                                hasValidatedAndIsCorrect
                                    ? Theme.of(context).colorScheme.secondary
                                    : Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                      const Spacer(), // pushes the button down
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24.0),
                        child: SizedBox(
                          width: 240,
                          child: ElevatedButton(
                            onPressed: _handleButtonPress,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  hasValidated
                                      ? hasValidatedAndIsCorrect
                                          ? Theme.of(context).colorScheme.primary
                                          : Theme.of(context).colorScheme.secondary
                                      : Theme.of(context).colorScheme.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 60,
                                vertical: 15,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              hasValidated ? 'Terminer' : 'Valider',
                              style: Theme.of(
                                context,
                              ).textTheme.labelLarge?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
        ),
      ),
    );
  }
}
