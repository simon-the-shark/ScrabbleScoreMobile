import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../models/move.dart';
import '../models/word_tile.dart';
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

  late final _language = context.read<Game>().language;

  List<WordTile> _word = [];

  /// Whether the next letter is going to be a blank.
  bool _blankPending = false;
  bool _bonus50 = false;
  bool _keyboardVisible = true;
  bool _saving = false;

  int get _totalScore =>
      _word.letterScore * _word.wordFactor + (_bonus50 ? 50 : 0);

  WordTile _tile(String letter, {bool isBlank = false}) => WordTile(
    letter,
    _language.pointsOf(letter),
    isBlank: isBlank || _language.isBlankOnly(letter),
  );

  void _addLetter(String letter) {
    if (!_language.hasLetter(letter)) return;
    setState(() {
      _word.add(_tile(letter, isBlank: _blankPending));
      _blankPending = false;
    });
  }

  void _backspace() => setState(() {
    if (_blankPending) {
      _blankPending = false;
    } else if (_word.isNotEmpty) {
      _word.removeLast();
    }
  });

  void _toggleBlank() => setState(() => _blankPending = !_blankPending);

  void _setSpokenWord(String text) => setState(() {
    _word = _language.split(text).map(_tile).toList();
    _blankPending = false;
  });

  void _showKeyboard(bool visible) =>
      setState(() => _keyboardVisible = visible);

  Future<void> _chooseMultiplier(int index) async {
    _showKeyboard(false);
    final tile = _word[index];
    final multiplier = await showDialog<Multiplier>(
      context: context,
      builder: (_) => MultipliersDialog(tile),
    );
    if (multiplier == null || !mounted) return;
    setState(() => _word[index] = tile.withMultiplier(multiplier));
  }

  Future<void> _askForBonus() async {
    _showKeyboard(false);
    final confirmed = await confirm(
      context,
      title: context.l10n.bonusTitle,
      content: context.l10n.bonusContent,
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
          word: _word.text,
        ),
      ),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    // Somebody might have finished the game, which closes this screen.
    if (added && route!.isCurrent) navigator.pop();
  }

  List<Widget> _buildTiles() => [
    for (final (i, tile) in _word.indexed)
      ScrabbleTile(
        letter: tile.label,
        points: tile.points,
        multiplier: tile.multiplier,
        onTap: () => _chooseMultiplier(i),
      ),
    if (_blankPending) const ScrabbleTile(letter: '', points: 0),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final checkWord =
        _word.isNotEmpty &&
        context.watch<ScrabbleDictionary>().sourceOf(_language) !=
            DictionarySource.none;
    final factor = _word.wordFactor;
    final score = [
      '${_word.letterScore}',
      if (factor > 1) ' × $factor',
      if (_bonus50) ' + 50',
      if (factor > 1 || _bonus50) ' = $_totalScore',
    ].join();
    return PopScope(
      canPop: !_keyboardVisible,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _showKeyboard(false);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.points(score)),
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
                          child: _word.isEmpty && !_blankPending
                              ? Text(
                                  l10n.enterWord,
                                  style: textTheme.headlineSmall?.copyWith(
                                    fontStyle: FontStyle.italic,
                                  ),
                                )
                              : Column(
                                  children: [
                                    Wrap(children: _buildTiles()),
                                    const SizedBox(height: 7),
                                    Text(
                                      l10n.tapTile,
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
                          child: DictionaryCheckWidget(_language, _word.text),
                        ),
                      if (!_keyboardVisible && (_word.isNotEmpty || _bonus50))
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 24),
                            child: FilledButton(
                              onPressed: _saving ? null : _submit,
                              child: Text(l10n.addWord),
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
                              _language,
                              onStart: () => _showKeyboard(false),
                              onResult: _setSpokenWord,
                            ),
                            if (!_keyboardVisible)
                              FloatingActionButton(
                                heroTag: 'keyboard',
                                tooltip: l10n.keyboard,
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
                _language,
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
