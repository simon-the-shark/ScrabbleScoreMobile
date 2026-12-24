import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'helpers/db_helper.dart';
import 'providers/game.dart';
import 'providers/games.dart';
import 'providers/scrabble_dictionary.dart';
import 'screens/dictionary_screen.dart';
import 'screens/final_screen.dart';
import 'screens/game_menu_screen.dart';
import 'screens/history_screen.dart';
import 'screens/home_screen.dart';
import 'screens/result_screen.dart';
import 'screens/users_screen.dart';
import 'widgets/progress_chip.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pl_PL');
  runApp(const MyApp());
}

final _messengerKey = GlobalKey<ScaffoldMessengerState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static ThemeData _theme() {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(13),
    );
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
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 13),
          shape: shape,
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
            onSessionLost: () => _messengerKey.currentState?.showSnackBar(
              const SnackBar(
                content: Text(
                  'Wspólna rozgrywka wygasła. Grasz dalej tylko na tym telefonie.',
                ),
              ),
            ),
          ),
        ),
        ChangeNotifierProvider(create: (_) => ScrabbleDictionary()),
        ChangeNotifierProvider(create: (_) => Games()),
      ],
      child: MaterialApp(
        title: 'ScrabbleScore Mobile',
        scaffoldMessengerKey: _messengerKey,
        theme: _theme(),
        locale: const Locale('pl'),
        supportedLocales: const [Locale('pl')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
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
        home: const HomeScreen(),
        routes: {
          UsersScreen.routeName: (_) => const UsersScreen(),
          GameMenuScreen.routeName: (_) => const GameMenuScreen(),
          FinalScreen.routeName: (_) => const FinalScreen(),
          ResultScreen.routeName: (_) => const ResultScreen(),
          HistoryScreen.routeName: (_) => const HistoryScreen(),
          DictionaryScreen.routeName: (_) => const DictionaryScreen(),
        },
      ),
    );
  }
}

class _SavingChip extends StatelessWidget {
  const _SavingChip();

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: SafeArea(
        child: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: EdgeInsets.only(top: 60, right: 10),
            child: Material(
              color: Colors.transparent,
              child: ProgressChip(
                'Zapisywanie',
                color: Color.fromRGBO(108, 117, 125, 1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
