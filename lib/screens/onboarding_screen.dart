import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../providers/settings.dart';
import '../widgets/fill_scroll_view.dart';

/// Shown instead of the home screen until the game language is chosen.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late var _language = context.read<Settings>().gameLanguage;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('ScrabbleScore')),
      body: FillScrollView(
        padding: const EdgeInsets.all(20),
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.chooseGameLanguage, style: textTheme.titleLarge),
              const SizedBox(height: 5),
              Text(l10n.changeLater, style: textTheme.bodyMedium),
              const SizedBox(height: 15),
              RadioGroup<Language>(
                groupValue: _language,
                onChanged: (value) => setState(() => _language = value!),
                child: Column(
                  children: [
                    for (final language in Language.values)
                      RadioListTile(
                        contentPadding: EdgeInsets.zero,
                        horizontalTitleGap: 0,
                        value: language,
                        title: Text(
                          language.nativeName,
                          style: textTheme.titleMedium,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: FilledButton(
              onPressed: () =>
                  context.read<Settings>().setGameLanguage(_language),
              child: Text(l10n.next),
            ),
          ),
        ],
      ),
    );
  }
}
