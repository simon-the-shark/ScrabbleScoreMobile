import 'package:material_ui/material_ui.dart';

import '../helpers/scrabble_helper.dart';

class KeyboardButton extends StatelessWidget {
  const KeyboardButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.onLongPress,
    this.active = false,
  });

  final Widget child;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;

  /// Whether to swap the colors.
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = [ScrabbleHelper.dirtyWhite, ScrabbleHelper.darkGreen];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: colors[active ? 1 : 0],
          foregroundColor: colors[active ? 0 : 1],
          iconColor: colors[active ? 0 : 1],
          elevation: 2,
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          animationDuration: Duration.zero,
        ),
        onPressed: onPressed,
        onLongPress: onLongPress,
        child: child,
      ),
    );
  }
}
