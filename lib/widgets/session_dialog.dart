import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../helpers/session_api.dart';
import '../l10n/l10n.dart';
import '../providers/game.dart';

/// Shares the current game or shows the code of an already shared one.
class ShareGameDialog extends StatefulWidget {
  const ShareGameDialog({super.key});

  @override
  State<ShareGameDialog> createState() => _ShareGameDialogState();
}

class _ShareGameDialogState extends State<ShareGameDialog> {
  bool _loading = false;
  SessionProblem? _error;

  Future<void> _share() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<Game>().share();
    } on SessionException catch (error) {
      _error = error.problem;
    }
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final game = context.watch<Game>();
    final code = game.sessionCode;
    final theme = Theme.of(context);
    if (code == null) {
      return AlertDialog(
        title: Text(l10n.shareTitle),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.shareInfo),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  l10n.sessionProblem(_error!),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: _loading ? null : _share,
            child: Text(_loading ? l10n.connecting : l10n.share),
          ),
        ],
      );
    }
    return AlertDialog(
      title: Text(l10n.gameCode),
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
                tooltip: l10n.copyCode,
                onPressed: () => Clipboard.setData(ClipboardData(text: code)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l10n.joinHint(l10n.joinGame), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(
            game.isConnected ? l10n.connected : l10n.connecting,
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
          child: Text(l10n.detachPhone),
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
  SessionProblem? _error;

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
        _error = error.problem;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canJoin = !_loading && _controller.text.length == _codeLength;
    return PopScope(
      canPop: !_loading,
      child: AlertDialog(
        title: Text(l10n.joinGame),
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
            labelText: l10n.gameCode,
            errorText: _error == null ? null : l10n.sessionProblem(_error!),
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
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: canJoin ? _join : null,
            child: Text(_loading ? l10n.connecting : l10n.join),
          ),
        ],
      ),
    );
  }
}
