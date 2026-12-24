import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Teal background for the system status bar on screens without an app bar.
class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: Container(
        height: MediaQuery.paddingOf(context).top,
        color: Colors.teal,
      ),
    );
  }
}
