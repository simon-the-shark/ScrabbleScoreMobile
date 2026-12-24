import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/session_api.dart';
import '../providers/game.dart';

/// Shares the current game or shows the code of an already shared one.
class ShareGameDialog extends StatefulWidget {
  const ShareGameDialog({super.key});

  @override
  State<ShareGameDialog> createState() => _ShareGameDialogState();
}

class _ShareGameDialogState extends State<ShareGameDialog> {
  bool _loading = false;
  String? _error;

  Future<void> _share() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<Game>().share();
    } on SessionException catch (error) {
      _error = error.message;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final game = context.watch<Game>();
    final code = game.sessionCode;
    final theme = Theme.of(context);
    if (code == null) {
      return AlertDialog(
        title: const Text('Gra na wielu telefonach'),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Udostępnij rozgrywkę, a inni dołączą do niej kodem i będą mogli wpisywać słowa ze swoich telefonów. Nie każdy musi dołączać: punkty dowolnego gracza można wpisać z każdego telefonu.',
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  _error!,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Anuluj'),
          ),
          TextButton(
            onPressed: _loading ? null : _share,
            child: Text(_loading ? 'Łączenie...' : 'Udostępnij'),
          ),
        ],
      );
    }
    return AlertDialog(
      title: const Text('Kod rozgrywki'),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FittedBox(
                  child: Text(
                    code,
                    style: theme.textTheme.displaySmall?.copyWith(
                      letterSpacing: 6,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy),
                tooltip: 'Kopiuj kod',
                onPressed: () => Clipboard.setData(ClipboardData(text: code)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Na drugim telefonie wybierz „Dołącz do gry” i wpisz ten kod.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            game.isConnected ? 'Połączono' : 'Łączenie z serwerem...',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            game.unshare();
            Navigator.of(context).pop();
          },
          child: const Text('Odłącz ten telefon'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}

/// Pops with `true` once the game is joined.
class JoinGameDialog extends StatefulWidget {
  const JoinGameDialog({super.key});

  @override
  State<JoinGameDialog> createState() => _JoinGameDialogState();
}

class _JoinGameDialogState extends State<JoinGameDialog> {
  static const _codeLength = 6;

  final _controller = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final navigator = Navigator.of(context);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<Game>().join(_controller.text);
      if (mounted) navigator.pop(true);
    } on SessionException catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = error.message;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final canJoin = !_loading && _controller.text.length == _codeLength;
    return PopScope(
      canPop: !_loading,
      child: AlertDialog(
        title: const Text('Dołącz do gry'),
        content: TextField(
          controller: _controller,
          autofocus: true,
          autocorrect: false,
          enableSuggestions: false,
          maxLength: _codeLength,
          textAlign: TextAlign.center,
          textCapitalization: TextCapitalization.characters,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp('[0-9a-zA-Z]')),
          ],
          style: const TextStyle(fontSize: 28, letterSpacing: 6),
          decoration: InputDecoration(
            labelText: 'Kod rozgrywki',
            errorText: _error,
            errorMaxLines: 3,
            counterText: '',
          ),
          onChanged: (_) => setState(() => _error = null),
          onSubmitted: (_) {
            if (canJoin) _join();
          },
        ),
        actions: [
          TextButton(
            onPressed: _loading ? null : () => Navigator.of(context).pop(),
            child: const Text('Anuluj'),
          ),
          TextButton(
            onPressed: canJoin ? _join : null,
            child: Text(_loading ? 'Łączenie...' : 'Dołącz'),
          ),
        ],
      ),
    );
  }
}
