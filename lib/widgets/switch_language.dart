import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lausanne_quest/l10n/app_localizations.dart';
import 'package:lausanne_quest/l10n/local_cubit.dart';

class SwitchLanguage extends StatelessWidget {
  final bool highContrast;

  const SwitchLanguage({
    super.key,
    this.highContrast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 240,
        // color: Theme.of(context).colorScheme.onPrimary,
        padding: const EdgeInsets.all(8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.homeEnglish,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: context.read<LocaleCubit>().state == const Locale('en')
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: highContrast
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 40),
            Switch(
              // activeTrackColor: Colors.orange,
              // inactiveTrackColor: Colors.blue,
              // activeColor: Colors.red,
              value: context.read<LocaleCubit>().state == const Locale('fr'),
              onChanged: (value) {
                final newLocale =
                    value ? const Locale('fr') : const Locale('en');
                context.read<LocaleCubit>().setLocale(newLocale);
              },
            ),
            const SizedBox(height: 40),
            Text(
              AppLocalizations.of(context)!.homeFrench,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: context.read<LocaleCubit>().state == const Locale('fr')
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: highContrast
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
