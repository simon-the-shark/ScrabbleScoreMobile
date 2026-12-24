import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/language.dart';
import '../styles.dart';
import 'keyboard_button.dart';

/// On-screen keyboard with letters of the [language], some of them under a long
/// press.
class ScrabbleKeyboard extends StatelessWidget {
  const ScrabbleKeyboard(
    this.language, {
    super.key,
    required this.onLetter,
    required this.onBackspace,
    required this.onBlank,
    required this.onEnter,
    this.blankActive = false,
  });

  final Language language;
  final void Function(String) onLetter;
  final VoidCallback onBackspace;
  final VoidCallback onBlank;
  final VoidCallback onEnter;
  final bool blankActive;

  static const _height = 200.0;

  Widget _letter(String letter) {
    final special = language.longPress[letter];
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
            Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(letter, style: Styles.tileText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(
    Widget icon,
    VoidCallback onPressed, {
    int flex = 3,
    bool active = false,
  }) => Expanded(
    flex: flex,
    child: KeyboardButton(active: active, onPressed: onPressed, child: icon),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final [first, second, third] = [
      for (final row in language.keyboardRows) row.map(_letter),
    ];
    final backspace = _action(
      Icon(Icons.backspace, semanticLabel: l10n.delete),
      onBackspace,
      // As wide as a letter next to them.
      flex: second.length < 10 ? 2 : 3,
    );
    final blank = _action(
      RotationTransition(
        turns: const AlwaysStoppedAnimation(-15 / 360),
        child: Icon(Icons.check_box_outline_blank, semanticLabel: l10n.blank),
      ),
      onBlank,
      active: blankActive,
    );
    final enter = _action(
      Icon(Icons.subdirectory_arrow_left, semanticLabel: l10n.done),
      onEnter,
    );
    final rows = second.length < 10
        ? [
            [...first],
            [...second, backspace],
            [blank, ...third, enter],
          ]
        // No room for more in the second one.
        : [
            [...first],
            [...second],
            [blank, ...third, backspace, enter],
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
                for (final row in rows)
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
