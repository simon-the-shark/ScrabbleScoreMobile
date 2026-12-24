import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scrabble_score/l10n/l10n.dart';
import 'package:scrabble_score/main.dart';
import 'package:scrabble_score/models/language.dart';
import 'package:scrabble_score/widgets/my_custom_icons_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  setUpAll(() async {
    await useTemporaryDatabase();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/path_provider'),
        (_) async => '.',
      )
      ..setMockMethodCallHandler(
        const MethodChannel('plugin.csdcorp.com/speech_to_text'),
        (_) async => null,
      );
  });

  // The database does real I/O.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> start(
    WidgetTester tester,
    Size size,
    Map<String, Object> preferences,
  ) async {
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(preferences);
    await tester.pumpWidget(MyApp(await SharedPreferences.getInstance()));
    await settle(tester);
  }

  testWidgets('a whole local game', (tester) async {
    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await settle(tester);
    }

    // Preferences of the version which knew only Polish.
    await start(tester, const Size(390, 844), {
      'appLanguage': 'pl',
      'gameLanguage': 'pl',
      'dictionarySource': 'none',
      'rememberedSource': true,
    });
    await tap(find.text('Nowa gra'));
    await tester.enterText(find.byType(TextField).first, 'Ala');
    await tap(find.text('Rozpocznij rozgrywkę'));

    await tap(find.text('Ala'));
    for (final key in ['K', 'O', 'T']) {
      await tap(find.widgetWithText(FilledButton, key));
    }
    await tester.longPress(find.widgetWithText(FilledButton, 'A'));
    await settle(tester);
    expect(find.text('Punkty: 10'), findsOneWidget);
    await tap(find.byIcon(Icons.backspace));
    expect(find.text('Punkty: 5'), findsOneWidget);
    await tap(find.byIcon(Icons.subdirectory_arrow_left));
    await tap(find.text('K'));
    await tap(find.text('Potrójna premia słowna'));
    await tap(find.text('OK'));
    expect(find.text('Punkty: 5 × 3 = 15'), findsOneWidget);
    await tap(find.text('Dolicz słowo'));
    expect(find.text('Ostatni ruch: Ala +15 (KOT)'), findsOneWidget);

    await tap(find.text('Zakończ rozgrywkę'));
    await tap(find.text('< Gracz 2 >'));
    await tap(find.widgetWithText(FilledButton, 'B'));
    await tap(find.byIcon(Icons.subdirectory_arrow_left));
    await tap(find.text('Zobacz wyniki'));
    expect(find.text('Wyniki'), findsOneWidget);
    expect(find.text('18'), findsOneWidget);
    expect(find.text('-3'), findsOneWidget);
    // No third place in a game of two.
    expect(find.byIcon(MyCustomIcons.medal), findsOneWidget);

    await tap(find.byType(CloseButton));
    await tap(find.text('Historia'));
    expect(find.text('#1'), findsOneWidget);
    await tap(find.byType(BackButton));

    // Resuming.
    Future<void> leaveNewGame(String name) async {
      await tap(find.text('Nowa gra'));
      await tester.enterText(find.byType(TextField).first, name);
      await tap(find.text('Rozpocznij rozgrywkę'));
      await tap(find.byType(CloseButton));
      await tap(find.text('Wyjdź'));
    }

    final resume = find.widgetWithText(FilledButton, 'Wznów grę');
    expect(tester.widget<FilledButton>(resume).onPressed, isNull);

    // The only one opens right away.
    await leaveNewGame('Ola');
    await tap(resume);
    expect(find.text('Zakończ rozgrywkę'), findsOneWidget);
    await tap(find.byType(CloseButton));
    await tap(find.text('Wyjdź'));

    await leaveNewGame('Ela');
    await tap(find.text('Wznów grę (2)'));
    expect(find.textContaining('Ela 0'), findsOneWidget);
    await tap(find.textContaining('Ola 0'));
    expect(find.text('Zakończ rozgrywkę'), findsOneWidget);
    expect(find.text('Ola'), findsOneWidget);
    await tap(find.byType(CloseButton));
    await tap(find.text('Wyjdź'));

    // Deleting.
    await tap(find.text('Historia'));
    final games = find.byType(ListTile);
    expect(games, findsNWidgets(3));
    await tester.longPress(games.at(0));
    await settle(tester);
    await tap(games.at(1));
    await tap(find.byIcon(Icons.delete));
    expect(find.text('Usunąć 2 rozgrywki?'), findsOneWidget);
    await tap(find.text('Anuluj'));
    expect(games, findsNWidgets(3));
    await tap(find.byIcon(Icons.delete));
    await tap(find.text('Usuń'));
    expect(games, findsOneWidget);
  });

  // Small enough for texts and keyboards to overflow if anything does.
  for (final language in Language.values) {
    testWidgets('a game in ${language.nativeName}', (tester) async {
      Future<void> tap(Finder finder) async {
        await tester.ensureVisible(finder);
        await tester.tap(finder);
        await settle(tester);
      }

      // The onboarding, with an unsupported language of the phone.
      tester.platformDispatcher.localesTestValue = const [Locale('fr')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await start(tester, const Size(320, 568), {});
      final english = lookupAppLocalizations(const Locale('en'));
      expect(find.text(english.newGame), findsNothing);
      await tap(find.text(language.nativeName));
      await tap(find.text(english.next));

      await tap(find.text(english.settings));
      expect(find.text(language.nativeName), findsOneWidget);
      await tap(find.text(english.systemLanguage));
      await tap(find.text(language.nativeName).last);

      final l10n = lookupAppLocalizations(language.locale);
      expect(find.text(l10n.dictionaryOnline), findsOneWidget);
      await tap(find.text(l10n.done));

      await tap(find.text(l10n.newGame));
      expect(find.text(language.nativeName), findsNothing);
      await tap(find.text(l10n.next));
      await tap(find.text(l10n.dictionaryOff));
      await tap(find.text(l10n.startGame));

      await tap(find.text(l10n.defaultPlayerName(1)));
      final keys = [for (final row in language.keyboardRows) ...row]
          .where(language.hasLetter);
      for (final key in keys) {
        await tester.tap(find.widgetWithText(FilledButton, key).last);
        await tester.pump();
      }
      final score = keys.fold(0, (sum, key) => sum + language.pointsOf(key));
      expect(find.text(l10n.points('$score')), findsOneWidget);
      await tap(find.byIcon(Icons.subdirectory_arrow_left));
      await tap(find.text(l10n.addWord));
      expect(find.text('$score'), findsOneWidget);

      await tap(find.text(l10n.finishGame));
      await tap(find.text(l10n.showResults));
      expect(find.text(l10n.results), findsOneWidget);
      await tap(find.byType(CloseButton));
      await tap(find.text(l10n.history));
      expect(find.byType(ListTile), findsWidgets);
    });
  }

  testWidgets('game language is changed in the settings', (tester) async {
    await start(tester, const Size(390, 844), {
      'appLanguage': 'en',
      'gameLanguage': 'en',
      'dictionarySource.de': 'none',
      'rememberedSource.de': true,
    });
    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await settle(tester);
    }

    await tap(find.text('Settings'));
    await tap(find.text('English').last);
    await tap(find.text('Deutsch').last);
    await tap(find.text('Done'));
    await tap(find.text('New game'));
    await tap(find.text('Start the game'));
    await tap(find.text('< Player 1 >'));
    await tap(find.widgetWithText(FilledButton, 'Ä'));
    expect(find.text('Points: 6'), findsOneWidget);
  });
}
