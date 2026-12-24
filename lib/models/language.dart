import 'dart:ui';

/// A language the game can be played in and the app is translated into.
///
/// To add one: describe it here, add `lib/l10n/app_<code>.arb` and a dictionary
/// on the backend (`src/dictionaries.ts` there). iOS needs it also in
/// `ios/Runner/Info.plist` and `InfoPlist.xcstrings`.
enum Language {
  pl(
    nativeName: 'Polski',
    speechLocale: 'pl_PL',
    tiles: {
      1: 'A E I N O R S W Z',
      2: 'C D K L M P T Y',
      3: 'B G H J Ł U',
      5: 'Ą Ę F Ó Ś Ż',
      6: 'Ć',
      7: 'Ń',
      9: 'Ź',
    },
    keyboard: ['Q W E R T Y U I O P', 'A S D F G H J K L', 'Z X C V B N M'],
    longPress: {
      'E': 'Ę',
      'O': 'Ó',
      'A': 'Ą',
      'S': 'Ś',
      'L': 'Ł',
      'Z': 'Ż',
      'X': 'Ź',
      'N': 'Ń',
      'C': 'Ć',
    },
    dictionary: DictionaryInfo(
      file: 'sjp-20200717',
      source: 'sjp.pl (23.07.2020)',
      license: 'CC BY 4.0',
      url: 'https://sjp.pl/sl/growy/',
      zippedMb: 47.9,
      unpackedMb: 134,
    ),
  ),
  en(
    nativeName: 'English',
    speechLocale: 'en_US',
    tiles: {
      1: 'A E I L N O R S T U',
      2: 'D G',
      3: 'B C M P',
      4: 'F H V W Y',
      5: 'K',
      8: 'J X',
      10: 'Q Z',
    },
    keyboard: ['Q W E R T Y U I O P', 'A S D F G H J K L', 'Z X C V B N M'],
    dictionary: DictionaryInfo(
      file: 'en-20261224',
      source: 'ENABLE',
      license: 'public domain',
      url: 'https://github.com/dolph/dictionary',
      zippedMb: 0.9,
      unpackedMb: 3,
    ),
  ),
  de(
    nativeName: 'Deutsch',
    speechLocale: 'de_DE',
    tiles: {
      1: 'A D E I N R S T U',
      2: 'G H L O',
      3: 'B M W Z',
      4: 'C F K P',
      6: 'Ä J Ü V',
      8: 'Ö X',
      10: 'Q Y',
    },
    keyboard: [
      'Q W E R T Z U I O P Ü',
      'A S D F G H J K L Ö Ä',
      'Y X C V B N M',
    ],
    dictionary: DictionaryInfo(
      file: 'de-20261224',
      source: 'german-wordlist',
      license: 'CC0 1.0',
      url: 'https://github.com/enz/german-wordlist',
      zippedMb: 3.2,
      unpackedMb: 10,
    ),
  ),
  nl(
    nativeName: 'Nederlands',
    speechLocale: 'nl_NL',
    tiles: {
      1: 'A E I N O',
      2: 'D R S T',
      3: 'B G K L M P',
      4: 'F H J U V Z',
      5: 'C W',
      8: 'X Y',
      10: 'Q',
    },
    keyboard: ['Q W E R T Y U I O P', 'A S D F G H J K L', 'Z X C V B N M'],
    dictionary: DictionaryInfo(
      file: 'nl-20261224',
      source: 'OpenTaal',
      license: 'CC BY 3.0',
      url: 'https://github.com/OpenTaal/opentaal-wordlist',
      zippedMb: 1.8,
      unpackedMb: 5,
    ),
  ),
  nb(
    nativeName: 'Norsk bokmål',
    speechLocale: 'nb_NO',
    tiles: {
      1: 'A D E I L N R S T',
      2: 'F G K M O',
      3: 'H',
      4: 'B J P U V Å',
      5: 'Ø',
      6: 'Y Æ',
      8: 'W',
      10: 'C',
    },
    blankOnly: 'Q X Z Ä Ö Ü',
    keyboard: [
      'Q W E R T Y U I O P Å',
      'A S D F G H J K L Ø Æ',
      'Z X C V B N M',
    ],
    longPress: {'A': 'Ä', 'O': 'Ö', 'U': 'Ü'},
    dictionary: DictionaryInfo(
      file: 'nb-20261224',
      source: 'Norsk ordbank (Språkbanken, Nasjonalbiblioteket)',
      license: 'CC BY 4.0',
      url: 'https://www.nb.no/sprakbanken/ressurskatalog/oai-nb-no-sbr-5/',
      zippedMb: 2.8,
      unpackedMb: 8,
    ),
  ),
  sv(
    nativeName: 'Svenska',
    speechLocale: 'sv_SE',
    tiles: {
      1: 'A D E I L N R S T',
      2: 'G H K M O',
      3: 'Ä F V',
      4: 'Å B Ö P U',
      7: 'J Y',
      8: 'C X',
      10: 'Z',
    },
    blankOnly: 'Q W Æ Ü',
    keyboard: [
      'Q W E R T Y U I O P Å',
      'A S D F G H J K L Ö Ä',
      'Z X C V B N M',
    ],
    longPress: {'A': 'Æ', 'U': 'Ü'},
    dictionary: DictionaryInfo(
      file: 'sv-20261224',
      source: 'SALDO (Språkbanken Text)',
      license: 'CC BY 4.0',
      url: 'https://spraakbanken.gu.se/en/resources/saldom',
      zippedMb: 3.8,
      unpackedMb: 12,
    ),
  ),
  ca(
    nativeName: 'Català',
    speechLocale: 'ca_ES',
    // The Q tile is commonly played as QU, a lone Q is for those who do not.
    tiles: {
      1: 'A E I L N O R S T U',
      2: 'C D M',
      3: 'B G P',
      4: 'F V',
      8: 'H J Q QU Z',
      10: 'Ç L·L NY X',
    },
    keyboard: ['QU E R T U I O P', 'A S D F G H J L L·L Ç', 'Z X C V B N NY M'],
    longPress: {'QU': 'Q'},
    dictionary: DictionaryInfo(
      file: 'ca-20261224',
      source: 'DISC (Joan Montané)',
      license: 'GPL 3.0',
      url: 'https://github.com/jmontane/disc',
      zippedMb: 2.9,
      unpackedMb: 9,
    ),
  );

  const Language({
    required this.nativeName,
    required this.speechLocale,
    required this._tiles,
    this._blankOnly = '',
    required this._keyboard,
    this.longPress = const {},
    required this.dictionary,
  });

  final String nativeName;

  /// For the speech recognition.
  final String speechLocale;

  /// Letters by their value.
  final Map<int, String> _tiles;

  /// Letters without a tile, which can be only played with a blank.
  final String _blankOnly;
  final List<String> _keyboard;

  /// Letters to type by a long press on another one.
  final Map<String, String> longPress;
  final DictionaryInfo dictionary;

  static final Map<Language, Map<String, int>> _points = {
    for (final language in values)
      language: {
        for (final MapEntry(key: points, value: letters)
            in language._tiles.entries)
          for (final letter in letters.split(' ')) letter: points,
      },
  };

  /// Null if there is no such language.
  static Language? byCode(String? code) => switch (code) {
    // Bokmål is the closest to what these phones are set to.
    'no' || 'nn' => nb,
    _ => values.asNameMap()[code],
  };

  /// The first of [locales] that is supported.
  static Language? firstOf(Iterable<Locale>? locales) => locales
      ?.map((locale) => byCode(locale.languageCode))
      .nonNulls
      .firstOrNull;

  /// ISO 639-1, the same as on the backend.
  String get code => name;
  Locale get locale => Locale(code);

  List<List<String>> get keyboardRows => [
    for (final row in _keyboard) row.split(' '),
  ];

  List<String> get _blankOnlyLetters =>
      _blankOnly.isEmpty ? const [] : _blankOnly.split(' ');

  bool hasTile(String letter) => _points[this]!.containsKey(letter);
  bool isBlankOnly(String letter) => _blankOnlyLetters.contains(letter);
  bool hasLetter(String letter) => hasTile(letter) || isBlankOnly(letter);

  /// Value of a tile, 0 for a blank.
  int pointsOf(String tile) => _points[this]![tile] ?? 0;

  /// Splits a written word into letters of this language, skipping whatever is
  /// not one.
  List<String> split(String text) {
    // The longest first, as e.g. NY is a single letter in Catalan.
    final letters = [..._points[this]!.keys, ..._blankOnlyLetters]
      ..sort((a, b) => b.length.compareTo(a.length));
    final upper = text.replaceAll('ß', 'ss').toUpperCase();
    final result = <String>[];
    for (var i = 0; i < upper.length;) {
      final letter =
          letters.where((letter) => upper.startsWith(letter, i)).firstOrNull ??
          _withoutAccent[upper[i]];
      if (letter != null && hasLetter(letter)) result.add(letter);
      i += letter?.length ?? 1;
    }
    return result;
  }

  /// Everybody loses the value of their unused tiles, and whoever has none
  /// left gains the value of all the others'.
  List<int> finalAdjustments(List<List<String>> unusedTiles) {
    final values = [
      for (final tiles in unusedTiles)
        tiles.fold(0, (sum, tile) => sum + pointsOf(tile)),
    ];
    final total = values.fold(0, (sum, value) => sum + value);
    return [
      for (var i = 0; i < unusedTiles.length; i++)
        unusedTiles[i].isEmpty ? total : -values[i],
    ];
  }
}

/// Where the words of a language come from.
class DictionaryInfo {
  const DictionaryInfo({
    required this.file,
    required this.source,
    required this.license,
    required this.url,
    required this.zippedMb,
    required this.unpackedMb,
  });

  /// Name on the backend and on the phone, without the extension.
  final String file;
  final String source;
  final String license;
  final String url;
  final double zippedMb;
  final int unpackedMb;
}

/// Accents matter only in the languages which have tiles with them.
final _withoutAccent = {
  for (final MapEntry(key: letter, value: accented) in const {
    'A': 'ÀÁÂÃÄÅ',
    'C': 'ÇĆ',
    'E': 'ÈÉÊË',
    'I': 'ÌÍÎÏ',
    'N': 'ÑŃ',
    'O': 'ÒÓÔÕÖ',
    'U': 'ÙÚÛÜ',
    'Y': 'ÝŸ',
  }.entries)
    for (final char in accented.split('')) char: letter,
};
