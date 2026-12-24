import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';
import 'keyboard_button.dart';

/// On-screen keyboard with Polish letters under a long press.
class ScrabbleKeyboard extends StatelessWidget {
  const ScrabbleKeyboard({
    super.key,
    required this.onLetter,
    required this.onBackspace,
    required this.onBlank,
    required this.onEnter,
    this.blankActive = false,
  });

  final void Function(String) onLetter;
  final VoidCallback onBackspace;
  final VoidCallback onBlank;
  final VoidCallback onEnter;
  final bool blankActive;

  static const _height = 200.0;
  static const _rows = ['QWERTYUIOP', 'ASDFGHJKL', 'ZXCVBNM'];
  static const _specialLetters = {
    'E': 'Ę',
    'O': 'Ó',
    'A': 'Ą',
    'S': 'Ś',
    'L': 'Ł',
    'Z': 'Ż',
    'X': 'Ź',
    'N': 'Ń',
    'C': 'Ć',
  };

  Widget _letter(String letter) {
    final special = _specialLetters[letter];
    return Expanded(
      flex: 2,
      child: KeyboardButton(
        onPressed: () => onLetter(letter),
        onLongPress: special == null ? null : () => onLetter(special),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (special != null)
              Positioned(
                top: 1,
                right: 3,
                child: Text(
                  special,
                  style: TextStyle(color: Colors.green.shade700, fontSize: 12),
                ),
              ),
            Center(child: Text(letter, style: ScrabbleHelper.textStyle)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final [first, second, third] = [
      for (final row in _rows) row.split('').map(_letter),
    ];
    return Material(
      color: Colors.grey.shade200,
      child: SafeArea(
        top: false,
        child: MediaQuery.withNoTextScaling(
          child: SizedBox(
            height: _height,
            child: Column(
              children: [
                for (final row in [
                  [...first],
                  [
                    ...second,
                    Expanded(
                      flex: 2,
                      child: KeyboardButton(
                        onPressed: onBackspace,
                        child: const Icon(
                          Icons.backspace,
                          semanticLabel: 'Usuń',
                        ),
                      ),
                    ),
                  ],
                  [
                    Expanded(
                      flex: 3,
                      child: KeyboardButton(
                        active: blankActive,
                        onPressed: onBlank,
                        child: const RotationTransition(
                          turns: AlwaysStoppedAnimation(-15 / 360),
                          child: Icon(
                            Icons.check_box_outline_blank,
                            semanticLabel: 'Blank',
                          ),
                        ),
                      ),
                    ),
                    ...third,
                    Expanded(
                      flex: 3,
                      child: KeyboardButton(
                        onPressed: onEnter,
                        child: const Icon(
                          Icons.subdirectory_arrow_left,
                          semanticLabel: 'Gotowe',
                        ),
                      ),
                    ),
                  ],
                ])
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: row,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
