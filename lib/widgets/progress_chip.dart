import 'package:material_ui/material_ui.dart';

/// Chip with white text and a spinner.
class ProgressChip extends StatelessWidget {
  const ProgressChip(this.label, {super.key, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: color,
      side: BorderSide.none,
      label: Text(label, style: const TextStyle(color: Colors.white)),
      avatar: const CircularProgressIndicator(
        strokeWidth: 3,
        color: Colors.white,
      ),
    );
  }
}
