import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Blinking text cursor. Give it a new key to restart the blinking.
class Cursor extends StatefulWidget {
  const Cursor({super.key, required this.color, required this.height});

  final Color color;
  final double height;

  @override
  State<Cursor> createState() => _CursorState();
}

class _CursorState extends State<Cursor> {
  late final Timer _timer;
  bool _visible = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) => setState(() => _visible = !_visible),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: widget.height,
      color: _visible ? widget.color : Colors.transparent,
    );
  }
}
