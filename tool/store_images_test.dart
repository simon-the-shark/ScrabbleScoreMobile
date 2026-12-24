// Renders the App Store and Google Play images in every language, straight into
// the fastlane folders. Needs ImageMagick:
//
//   fvm flutter test tool/store_images_test.dart [--name=pl]
//
// It takes the port of a local backend, so stop that one first.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scrabble_score/config.dart';
import 'package:scrabble_score/helpers/db_helper.dart';
import 'package:scrabble_score/l10n/l10n.dart';
import 'package:scrabble_score/main.dart';
import 'package:scrabble_score/models/language.dart';
import 'package:scrabble_score/models/saved_game.dart';
import 'package:scrabble_score/widgets/scrabble_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../test/helpers.dart';

typedef _Texts = ({
  String appStore,
  String googlePlay,
  List<String> names,

  /// Typed in the app, so it should be in the dictionary.
  String word,
  String lastWord,

  /// In the order of [_shots].
  List<String> captions,
  String banner,
  String tagline,
});

const _texts = <Language, _Texts>{
  Language.pl: (
    appStore: 'pl',
    googlePlay: 'pl-PL',
    names: ['Ania', 'Tomek', 'Kasia', 'Marek'],
    word: 'ŻÓŁW',
    lastWord: 'jeżyk',
    captions: [
      'Punkty wszystkich\nzawsze pod ręką',
      'Wpisz słowo,\napka policzy resztę',
      'Premie literowe\ni słowne',
      'Grajcie z wielu\ntelefonów naraz',
      'A na koniec\npodium',
    ],
    banner: 'PUNKTY',
    tagline: 'Liczy wynik, Ty układasz słowa',
  ),
  Language.en: (
    appStore: 'en-US',
    googlePlay: 'en-US',
    names: ['Emma', 'Jack', 'Olivia', 'Noah'],
    word: 'QUIZ',
    lastWord: 'hedgehog',
    captions: [
      'Everybody’s score\nalways at hand',
      'Enter a word,\nthe app does the rest',
      'Letter and word\nbonuses',
      'Play on many\nphones at once',
      'And a podium\nat the end',
    ],
    banner: 'POINTS',
    tagline: 'It keeps score, you make words',
  ),
  Language.de: (
    appStore: 'de-DE',
    googlePlay: 'de-DE',
    names: ['Anna', 'Lukas', 'Lena', 'Paul'],
    word: 'LÖWE',
    lastWord: 'igel',
    captions: [
      'Alle Punkte\nimmer im Blick',
      'Wort eingeben,\ndie App rechnet',
      'Buchstaben- und\nWortprämien',
      'Auf mehreren Handys\ngleichzeitig spielen',
      'Und am Ende\ndas Podium',
    ],
    banner: 'PUNKTE',
    tagline: 'Zählt die Punkte, du legst die Wörter',
  ),
  Language.nl: (
    appStore: 'nl-NL',
    googlePlay: 'nl-NL',
    names: ['Sanne', 'Daan', 'Lotte', 'Bram'],
    word: 'FIETS',
    lastWord: 'stroopwafel',
    captions: [
      'Ieders punten\naltijd bij de hand',
      'Voer een woord in,\nde app telt',
      'Letter- en\nwoordbonussen',
      'Speel op meerdere\ntelefoons tegelijk',
      'En tot slot\nhet podium',
    ],
    banner: 'PUNTEN',
    tagline: 'Telt de punten, jij legt de woorden',
  ),
  Language.nb: (
    appStore: 'no',
    googlePlay: 'no-NO',
    names: ['Ingrid', 'Lars', 'Nora', 'Ole'],
    word: 'BJØRN',
    lastWord: 'blåbær',
    captions: [
      'Alles poeng\nalltid for hånden',
      'Skriv inn ordet,\nappen regner ut',
      'Bokstav- og\nordbonuser',
      'Spill på flere\ntelefoner samtidig',
      'Og til slutt\npallen',
    ],
    banner: 'POENG',
    tagline: 'Teller poeng mens du legger ord',
  ),
  Language.sv: (
    appStore: 'sv',
    googlePlay: 'sv-SE',
    names: ['Elsa', 'Erik', 'Maja', 'Nils'],
    word: 'FJÄRIL',
    lastWord: 'äpple',
    captions: [
      'Allas poäng\nalltid till hands',
      'Skriv in ordet,\nappen räknar',
      'Bokstavs- och\nordbonusar',
      'Spela på flera\ntelefoner samtidigt',
      'Och till sist\nprispallen',
    ],
    banner: 'POÄNG',
    tagline: 'Räknar poängen medan du lägger ord',
  ),
  Language.ca: (
    appStore: 'ca',
    googlePlay: 'ca',
    names: ['Laia', 'Marc', 'Núria', 'Pau'],
    word: 'COL·LEGI',
    lastWord: 'muntanya',
    captions: [
      'Els punts de tothom\nsempre a mà',
      'Escriu la paraula,\nl’app fa la resta',
      'Bonificacions de\nlletra i de paraula',
      'Jugueu des de\ndiversos telèfons',
      'I al final,\nel podi',
    ],
    banner: 'PUNTS',
    tagline: 'Compta els punts, tu fas les paraules',
  ),
};

const _shots = ['1-scores', '2-word', '3-bonus', '4-share', '5-results'];

/// [app] is the logical size of the app, drawn [appWidth] pixels wide.
typedef _Device = ({
  Size canvas,
  double captionSize,
  double captionHeight,
  Size app,
  double appWidth,
  List<String> Function(_Texts texts, int shot) paths,
});

final _devices = <String, _Device>{
  'iphone': (
    canvas: const Size(1320, 2868),
    captionSize: 116,
    captionHeight: 478,
    app: const Size(380, 790),
    appWidth: 1140,
    paths: (texts, shot) => [
      'ios/fastlane/screenshots/${texts.appStore}/iphone-${_shots[shot]}.png',
    ],
  ),
  'android': (
    canvas: const Size(1080, 1920),
    captionSize: 88,
    captionHeight: 360,
    app: const Size(380, 790),
    appWidth: 732,
    paths: (texts, shot) => [
      '${_playImages(texts)}/phoneScreenshots/${shot + 1}.png',
    ],
  ),
  'tablet': (
    canvas: const Size(2064, 2752),
    captionSize: 136,
    captionHeight: 520,
    app: const Size(860, 1085),
    appWidth: 1720,
    paths: (texts, shot) => [
      'ios/fastlane/screenshots/${texts.appStore}/ipad-${_shots[shot]}.png',
      '${_playImages(texts)}/sevenInchScreenshots/${shot + 1}.png',
      '${_playImages(texts)}/tenInchScreenshots/${shot + 1}.png',
    ],
  ),
};

String _playImages(_Texts texts) =>
    'android/fastlane/metadata/android/${texts.googlePlay}/images';

const _code = 'K5UZBF';
final _canvasKey = GlobalKey();

void main() {
  late HttpServer server;

  /// What the server says about the shared game.
  var session = <String, Object?>{};

  setUpAll(() async {
    final fonts = Directory(
      '${File(Platform.resolvedExecutable).parent.parent.parent.parent.path}'
      '/artifacts/material_fonts',
    );
    Future<void> load(String family, List<String> paths) async {
      final loader = FontLoader(family);
      for (final path in paths) {
        final bytes = File(path).readAsBytesSync();
        loader.addFont(Future.value(ByteData.sublistView(bytes)));
      }
      await loader.load();
    }

    await load('Roboto', [
      for (final weight in ['Regular', 'Medium', 'Bold'])
        '${fonts.path}/Roboto-$weight.ttf',
    ]);
    await load('MaterialIcons', ['${fonts.path}/MaterialIcons-Regular.otf']);
    await load('MyCustomIcons', ['assets/fonts/MyCustomIcons.ttf']);

    HttpOverrides.global = null;
    server = await HttpServer.bind('localhost', Uri.parse(apiUrl).port);
    server.listen((request) async {
      if (request.uri.path.endsWith('/ws')) {
        final socket = await WebSocketTransformer.upgrade(request);
        return socket.add(jsonEncode(session));
      }
      if (request.uri.path.endsWith('/finish')) {
        session = {
          ...session,
          'version': 2,
          'finished': true,
          'players': _players(session, [154, 91, 100, 70]),
        };
      }
      request.response
        ..headers.contentType = ContentType.json
        ..write(
          jsonEncode(
            request.uri.path.contains('/dictionaries/')
                ? {'approved': true}
                : session,
          ),
        );
      await request.response.close();
    });

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => Directory.systemTemp.path,
        );
    WidgetsApp.debugAllowBannerOverride = false;
  });
  tearDownAll(() => server.close(force: true));

  for (final MapEntry(key: language, value: texts) in _texts.entries) {
    for (final MapEntry(key: name, value: device) in _devices.entries) {
      testWidgets('${language.code} $name', (tester) async {
        final l10n = lookupAppLocalizations(language.locale);
        _setSize(tester, device.canvas);
        debugDisableShadows = false;

        session = {
          'code': _code,
          'language': language.code,
          'version': 1,
          'finished': false,
          'players': [
            for (final name in texts.names) {'name': name},
          ],
          'moves': [
            {
              'id': 'e5b1a4a0-3c4f-4c36-9d3c-1d2f5a7b8c9d',
              'player': 1,
              'points': 2 * _value(language, texts.lastWord),
              'word': texts.lastWord,
            },
          ],
        };
        session['players'] = _players(session, [142, 96, 104, 73]);
        await tester.runAsync(() async {
          await useTemporaryDatabase();
          await DatabaseHelper.insert(
            SavedGame.toRow(
              language: language,
              names: texts.names,
              points: [142, 96, 104, 73],
              finished: false,
              sessionCode: _code,
            ),
          );
        });
        // ignore: invalid_use_of_visible_for_testing_member
        SharedPreferences.setMockInitialValues({
          'appLanguage': language.code,
          'gameLanguage': language.code,
        });
        final app = MyApp(await SharedPreferences.getInstance());

        var caption = 0;
        Future<void> show() async {
          await tester.pumpWidget(
            _Poster(device: device, caption: texts.captions[caption], app: app),
          );
          await _settle(tester);
        }

        Future<void> shoot(int shot) async {
          caption = shot;
          await show();
          await _save(tester, device.paths(texts, shot));
        }

        Future<void> tap(Finder finder) async {
          await tester.tap(finder);
          await _settle(tester);
        }

        await show();
        await tap(find.text(l10n.resumeGame));
        await shoot(0);

        await tap(find.text(_code));
        await shoot(3);
        await tap(find.text('OK'));

        await tap(find.text(texts.names.first));
        final letters = language.split(texts.word);
        for (final letter in letters) {
          await _type(tester, language, letter);
        }
        await tap(find.byIcon(Icons.subdirectory_arrow_left));
        await tap(find.byType(ScrabbleTile).first);
        await tap(find.text(l10n.tripleLetter));
        await tap(find.text('OK'));
        await tap(find.byType(ScrabbleTile).at(letters.length - 1));
        await shoot(2);
        await tap(find.text(l10n.doubleWord));
        await tap(find.text('OK'));
        await tap(find.byIcon(Icons.keyboard));
        await shoot(1);

        await tap(find.byType(CloseButton)); // hides the keyboard
        await tap(find.byType(CloseButton));
        await tap(find.text(l10n.finishGame));
        await tap(find.text(l10n.showResults));
        await shoot(4);
        // Lets the pings and the timeouts of the closed socket run out.
        await tester.pump(const Duration(seconds: 30));
        debugDisableShadows = true;
      });
    }

    testWidgets('${language.code} feature graphic', (tester) async {
      const size = Size(1024, 500);
      _setSize(tester, size);
      debugDisableShadows = false;
      await tester.pumpWidget(_FeatureGraphic(language, texts));
      await _save(tester, ['${_playImages(texts)}/featureGraphic.png']);
      debugDisableShadows = true;
    });
  }
}

int _value(Language language, String word) => language
    .split(word)
    .fold(0, (sum, letter) => sum + language.pointsOf(letter));

List<Map<String, Object?>> _players(
  Map<String, Object?> session,
  List<int> points,
) => [
  for (final (i, player) in (session['players']! as List).indexed)
    {'name': (player as Map)['name'], 'points': points[i]},
];

void _setSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// The database and the server do real I/O.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 15)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _type(
  WidgetTester tester,
  Language language,
  String letter,
) async {
  final special = language.longPress.entries
      .where((entry) => entry.value == letter)
      .firstOrNull;
  final key = find.widgetWithText(FilledButton, special?.key ?? letter).last;
  await (special == null ? tester.tap(key) : tester.longPress(key));
  await _settle(tester);
}

Future<void> _save(WidgetTester tester, List<String> paths) => tester.runAsync(
  () async {
    final canvas =
        _canvasKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await canvas.toImage();
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    for (final path in paths) {
      final file = File(path);
      await file.parent.create(recursive: true);
      await file.writeAsBytes(png!.buffer.asUint8List());
      // The App Store refuses images with an alpha channel.
      final result = await Process.run('magick', [
        path,
        ...['-alpha', 'off', '-strip', '-define'],
        ...['png:compression-level=9', 'png24:$path'],
      ]);
      if (result.exitCode != 0) throw StateError('${result.stderr}');
    }
  },
);

/// The app under a caption.
class _Poster extends StatelessWidget {
  const _Poster({
    required this.device,
    required this.caption,
    required this.app,
  });

  final _Device device;
  final String caption;
  final Widget app;

  @override
  Widget build(BuildContext context) {
    final scale = device.appWidth / device.app.width;
    return _Canvas(
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF00A896), Color(0xFF00695C)],
      ),
      child: Column(
        children: [
          SizedBox(
            height: device.captionHeight,
            child: Center(
              child: Text(
                caption,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Roboto',
                  fontWeight: FontWeight.bold,
                  fontSize: device.captionSize,
                  height: 1.3,
                ),
              ),
            ),
          ),
          Container(
            width: device.appWidth,
            height: device.app.height * scale,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16 * scale),
              boxShadow: [
                BoxShadow(color: Colors.black38, blurRadius: 14 * scale),
              ],
            ),
            child: FittedBox(
              child: SizedBox.fromSize(
                size: device.app,
                child: MediaQuery(
                  data: MediaQueryData(size: device.app),
                  child: app,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureGraphic extends StatelessWidget {
  const _FeatureGraphic(this.language, this.texts);

  final Language language;
  final _Texts texts;

  @override
  Widget build(BuildContext context) {
    return _Canvas(
      gradient: const LinearGradient(colors: [Colors.teal, Colors.teal]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final letter in language.split(texts.banner))
                ScrabbleTile(
                  letter: letter,
                  points: language.pointsOf(letter),
                  sideSize: 104,
                ),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            texts.tagline,
            style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w500,
              fontSize: 42,
            ),
          ),
        ],
      ),
    );
  }
}

class _Canvas extends StatelessWidget {
  const _Canvas({required this.gradient, required this.child});

  final Gradient gradient;
  final Widget child;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    key: _canvasKey,
    child: Theme(
      data: ThemeData(),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: gradient),
          child: SizedBox.expand(child: child),
        ),
      ),
    ),
  );
}
