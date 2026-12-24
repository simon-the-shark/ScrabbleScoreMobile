import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/db_helper.dart';
import 'l10n/l10n.dart';
import 'models/language.dart';
import 'providers/game.dart';
import 'providers/games.dart';
import 'providers/scrabble_dictionary.dart';
import 'providers/settings.dart';
import 'screens/final_screen.dart';
import 'screens/game_menu_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/result_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/users_screen.dart';
import 'widgets/progress_chip.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(await SharedPreferences.getInstance()));
}

final _messengerKey = GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatelessWidget {
  const MyApp(this.prefs, {super.key});

  final SharedPreferences prefs;

  static ThemeData _theme() {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(13),
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: 30, vertical: 13);
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        primary: Colors.teal,
        surface: Colors.grey.shade50,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(padding: buttonPadding, shape: shape),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(padding: buttonPadding, shape: shape)
            .copyWith(
              side: WidgetStateProperty.resolveWith(
                (states) => BorderSide(
                  color: states.contains(WidgetState.disabled)
                      ? Colors.black12
                      : Colors.teal,
                ),
              ),
            ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        shape: CircleBorder(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => Game(
            onSessionLost: () {
              final messenger = _messengerKey.currentState;
              messenger?.showSnackBar(
                SnackBar(content: Text(messenger.context.l10n.sessionLost)),
              );
            },
          ),
        ),
        ChangeNotifierProvider(create: (_) => Settings(prefs)),
        ChangeNotifierProvider(create: (_) => ScrabbleDictionary(prefs)),
        ChangeNotifierProvider(create: (_) => Games()),
      ],
      builder: (context, _) => MaterialApp(
        title: 'ScrabbleScore Mobile',
        scaffoldMessengerKey: _messengerKey,
        theme: _theme(),
        locale: context.watch<Settings>().appLanguage?.locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        localeListResolutionCallback: (locales, _) =>
            (Language.firstOf(locales) ?? Language.en).locale,
        builder: (context, child) => Stack(
          children: [
            child!,
            ValueListenableBuilder(
              valueListenable: DatabaseHelper.saving,
              builder: (context, saving, _) =>
                  saving ? const _SavingChip() : const SizedBox.shrink(),
            ),
          ],
        ),
        home: Consumer<Settings>(
          builder: (_, settings, _) => settings.isGameLanguageChosen
              ? const HomeScreen()
              : const OnboardingScreen(),
        ),
        routes: {
          UsersScreen.routeName: (_) => const UsersScreen(),
          GameMenuScreen.routeName: (_) => const GameMenuScreen(),
          FinalScreen.routeName: (_) => const FinalScreen(),
          ResultScreen.routeName: (_) => const ResultScreen(),
          HistoryScreen.routeName: (_) => const HistoryScreen(),
          SettingsScreen.routeName: (_) => const SettingsScreen(),
        },
      ),
    );
  }
}

class _SavingChip extends StatelessWidget {
  const _SavingChip();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SafeArea(
        child: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(top: 60, right: 10),
            child: Material(
              color: Colors.transparent,
              child: ProgressChip(
                context.l10n.saving,
                color: const Color.fromRGBO(108, 117, 125, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
