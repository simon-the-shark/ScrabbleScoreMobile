import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scrabble_score/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  setUpAll(() async {
    await useTemporaryDatabase();
    await initializeDateFormatting('pl_PL');
    SharedPreferences.setMockInitialValues({
      'dictionarySource': 'none',
      'rememberedSource': true,
    });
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

  testWidgets('a whole local game', (tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    // The database does real I/O.
    Future<void> settle() async {
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 10)),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> tap(Finder finder) async {
      await tester.tap(finder);
      await settle();
    }

    await tester.pumpWidget(const MyApp());
    await settle();
    await tap(find.text('Nowa gra'));
    await tester.enterText(find.byType(TextField).first, 'Ala');
    await tap(find.text('Rozpocznij rozgrywkę'));

    await tap(find.text('Ala'));
    for (final key in ['K', 'O', 'T']) {
      await tap(find.widgetWithText(FilledButton, key));
    }
    await tester.longPress(find.widgetWithText(FilledButton, 'A'));
    await settle();
    expect(find.text('Punkty: 10'), findsOneWidget);
    await tap(find.byIcon(Icons.backspace));
    expect(find.text('Punkty: 5'), findsOneWidget);
    await tap(find.byIcon(Icons.subdirectory_arrow_left));
    await tap(find.text('K'));
    await tap(find.text('Potrójna premia słowna'));
    await tap(find.text('OK'));
    expect(find.text('Punkty: 5 x3'), findsOneWidget);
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
    expect(find.textContaining('Ela 0'), findsOneWidget);
    await tap(find.textContaining('Ola 0'));
    expect(find.text('Zakończ rozgrywkę'), findsOneWidget);
    expect(find.text('Ola'), findsOneWidget);
  });
}
