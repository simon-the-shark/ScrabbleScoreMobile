import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../widgets/name_widget.dart';
import '../widgets/resume_button.dart';
import '../widgets/session_dialog.dart';
import '../widgets/status_bar.dart';
import 'game_menu_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';
import 'users_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _padding = EdgeInsets.symmetric(horizontal: 30, vertical: 18);

  Future<void> _join(BuildContext context) async {
    final navigator = Navigator.of(context);
    final joined = await showDialog<bool>(
      context: context,
      builder: (_) => const JoinGameDialog(),
    );
    if (joined == true) navigator.pushNamed(GameMenuScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void open(String routeName) => Navigator.of(context).pushNamed(routeName);
    Widget button(String label, VoidCallback onPressed, {Color? color}) =>
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: color,
            padding: _padding,
          ),
          onPressed: onPressed,
          child: Text(label),
        );

    return Scaffold(
      body: Column(
        children: [
          const StatusBar(),
          Expanded(
            child: SafeArea(
              top: false,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    children: [
                      const NameWidget(),
                      const SizedBox(height: 60),
                      SizedBox(
                        width: 250,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          spacing: 10,
                          children: [
                            button(
                              l10n.newGame,
                              () => open(UsersScreen.routeName),
                            ),
                            button(
                              l10n.joinGame,
                              () => _join(context),
                              color: Colors.teal.shade800,
                            ),
                            const ResumeButton(padding: _padding),
                            button(
                              l10n.history,
                              () => open(HistoryScreen.routeName),
                              color: Colors.deepPurple,
                            ),
                            button(
                              l10n.settings,
                              () => open(SettingsScreen.routeName),
                              color: Colors.blueAccent.shade700,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
