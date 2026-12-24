import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/scrabble_helper.dart';
import '../models/move.dart';
import '../providers/game.dart';
import '../providers/scrabble_dictionary.dart';
import '../widgets/dialogs.dart';
import '../widgets/dictionary_check_widget.dart';
import '../widgets/multipliers_dialog.dart';
import '../widgets/scrabble_keyboard.dart';
import '../widgets/scrabble_tile.dart';
import '../widgets/speech_to_text.dart';

class WordScreen extends StatefulWidget {
  const WordScreen(this.player, {super.key});

  static const routeName = '/game/word';

  final int player;

  @override
  State<WordScreen> createState() => _WordScreenState();
}

class _WordScreenState extends State<WordScreen> {
  /// The same for every attempt, so that retrying after a network error does
  /// not count the word twice.
  final _moveId = Move.newId();

  /// See [ScrabbleHelper.calculateScoreWithLetterMultipliers] for the format.
  List<String> _word = [];

  /// Keyed by indexes of [_word].
  Map<int, Multiplier> _multipliers = {};
  bool _bonus50 = false;
  bool _keyboardVisible = true;
  bool _saving = false;

  bool get _blankPending => _word.lastOrNull == '(';

  int get _letterScore =>
      ScrabbleHelper.calculateScoreWithLetterMultipliers(_word, _multipliers);

  int get _wordFactor => _multipliers.values
      .where((multiplier) => multiplier.type == MultiplierType.word)
      .fold(1, (factor, multiplier) => factor * multiplier.value);

  int get _totalScore => _letterScore * _wordFactor + (_bonus50 ? 50 : 0);

  void _addLetter(String letter) {
    if (!ScrabbleHelper.letters.containsKey(letter)) return;
    setState(() => _word.addAll([letter, if (_blankPending) ')']));
  }

  void _backspace() {
    if (_word.isEmpty) return;
    setState(() {
      final length = _word.length - (_word.last == ')' ? 3 : 1);
      _word.removeRange(length, _word.length);
      _multipliers.removeWhere((index, _) => index >= length);
    });
  }

  void _toggleBlank() => setState(() {
    if (_blankPending) {
      _word.removeLast();
    } else {
      _word.add('(');
    }
  });

  void _setSpokenWord(String text) => setState(() {
    _multipliers = {};
    _word = text
        .toUpperCase()
        .split('')
        .where(
          (letter) =>
              letter != ' ' && ScrabbleHelper.letters.containsKey(letter),
        )
        .toList();
  });

  void _showKeyboard(bool visible) =>
      setState(() => _keyboardVisible = visible);

  Future<void> _chooseMultiplier(int index, String label) async {
    _showKeyboard(false);
    final multiplier = await showDialog<Multiplier>(
      context: context,
      builder: (_) =>
          MultipliersDialog(label, _multipliers[index] ?? Multiplier.none),
    );
    if (multiplier == null || !mounted) return;
    setState(() => _multipliers[index] = multiplier);
  }

  Future<void> _askForBonus() async {
    _showKeyboard(false);
    final confirmed = await confirm(
      context,
      title: 'Premia +50',
      content: 'Czy chcesz dodać premię 50 punktów za wyłożenie wszystkich płytek ze stojaczka podczas jednej tury?',
    );
    if (confirmed && mounted) setState(() => _bonus50 = true);
  }

  Future<void> _submit() async {
    final navigator = Navigator.of(context);
    final route = ModalRoute.of(context);
    setState(() => _saving = true);
    final added = await tryGameAction(
      context,
      () => context.read<Game>().addMove(
        Move(
          id: _moveId,
          player: widget.player,
          points: _totalScore,
          word: ScrabbleHelper.plainWord(_word),
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    // Somebody might have finished the game, which closes this screen.
    if (added && route!.isCurrent) navigator.pop();
  }

  List<Widget> _buildTiles() => [
    for (final (i, char) in _word.indexed)
      if (char == '(' && i == _word.length - 1)
        const ScrabbleTile(letter: '', points: 0)
      else if (ScrabbleHelper.letters[char] case final points?)
        _buildTile(i, char, points, isBlank: i > 0 && _word[i - 1] == '('),
  ];

  Widget _buildTile(
    int index,
    String letter,
    int points, {
    required bool isBlank,
  }) {
    final label = isBlank ? '($letter)' : letter;
    return ScrabbleTile(
      letter: label,
      points: isBlank ? 0 : points,
      multiplier: _multipliers[index] ?? Multiplier.none,
      onTap: () => _chooseMultiplier(index, label),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final plainWord = ScrabbleHelper.plainWord(_word);
    final checkWord =
        plainWord.isNotEmpty &&
        context.watch<ScrabbleDictionary>().source != DictionarySource.none;
    final factorLabel = _wordFactor > 1 ? ' x$_wordFactor' : '';
    return PopScope(
      canPop: !_keyboardVisible,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _showKeyboard(false);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Punkty: $_letterScore$factorLabel${_bonus50 ? ' +50' : ''}',
          ),
          actions: [
            if (!_bonus50)
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: _askForBonus,
                child: const Text('+50'),
              ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: SafeArea(
                top: false,
                bottom: !_keyboardVisible,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _showKeyboard(!_keyboardVisible),
                  child: Stack(
                    children: [
                      Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(vertical: 60),
                          child: _word.isEmpty
                              ? Text(
                                  'Wpisz ułożone słowo',
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                                )
                              : Column(
                                  children: [
                                    Wrap(children: _buildTiles()),
                                    const SizedBox(height: 7),
                                    Text(
                                      'Kliknij na płytkę, aby dodać premię',
                                      style: textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      if (checkWord)
                        Positioned(
                          top: 10,
                          right: 10,
                          child: DictionaryCheckWidget(plainWord),
                        ),
                      if (!_keyboardVisible &&
                          (plainWord.isNotEmpty || _bonus50))
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: FilledButton(
                              onPressed: _saving ? null : _submit,
                              child: const Text('Dolicz słowo'),
                            ),
                          ),
                        ),
                      Positioned(
                        bottom: 16,
                        right: 16,
                        child: Column(
                          spacing: 16,
                          children: [
                            SpeechToTextWidget(
                              onStart: () => _showKeyboard(false),
                              onResult: _setSpokenWord,
                            ),
                            if (!_keyboardVisible)
                              FloatingActionButton(
                                heroTag: 'keyboard',
                                tooltip: 'Klawiatura',
                                onPressed: () => _showKeyboard(true),
                                child: const Icon(Icons.keyboard),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_keyboardVisible)
              ScrabbleKeyboard(
                onLetter: _addLetter,
                onBackspace: _backspace,
                onBlank: _toggleBlank,
                blankActive: _blankPending,
                onEnter: () => _showKeyboard(false),
              ),
          ],
        ),
      ),
    );
  }
}
