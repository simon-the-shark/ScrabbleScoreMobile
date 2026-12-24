import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_to_text.dart';

class SpeechToTextWidget extends StatefulWidget {
  const SpeechToTextWidget({
    super.key,
    required this.onStart,
    required this.onResult,
  });

  final VoidCallback onStart;
  final void Function(String) onResult;

  @override
  State<SpeechToTextWidget> createState() => _SpeechToTextWidgetState();
}

class _SpeechToTextWidgetState extends State<SpeechToTextWidget> {
  final _speech = SpeechToText();
  bool _unavailable = false;
  double _level = 0;

  Future<void> _start() async {
    widget.onStart();
    final messenger = ScaffoldMessenger.of(context);
    var available = false;
    try {
      available = await _speech.initialize();
    } on Exception catch (error) {
      debugPrint('Speech recognition failed to start: $error');
    }
    if (!mounted) return;
    setState(() => _unavailable = !available);
    if (!available) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'Rozpoznawanie mowy niedostępne, brakuje uprawnień lub jest niedostępne na urządzeniu.',
          ),
        ),
      );
      return;
    }
    // The plugin is a singleton, so callbacks have to be replaced each time.
    _speech.statusListener = (_) => _update();
    _speech.errorListener = (_) => _update();
    await _speech.listen(
      onResult: (result) {
        if (mounted) widget.onResult(result.recognizedWords);
      },
      onSoundLevelChange: (level) {
        _level = level;
        _update();
      },
      listenOptions: SpeechListenOptions(
        partialResults: true,
        localeId: 'pl_PL',
      ),
    );
    _update();
  }

  void _update() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    unawaited(_speech.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listening = _speech.isListening;
    final glow = listening ? _level.clamp(0, 20).toDouble() : 0.0;
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.indigo.shade100,
            blurRadius: glow,
            spreadRadius: glow,
          ),
        ],
      ),
      child: FloatingActionButton(
        heroTag: 'speech_to_text',
        tooltip: 'Powiedz słowo',
        backgroundColor: listening ? Colors.indigoAccent : Colors.indigo,
        foregroundColor: listening ? Colors.yellow : Colors.white,
        onPressed: listening ? _speech.stop : _start,
        child: Icon(_unavailable ? Icons.mic_off : Icons.mic),
      ),
    );
  }
}
