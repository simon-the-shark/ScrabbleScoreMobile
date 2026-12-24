import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/game.dart';
import '../providers/scrabble_dictionary.dart';
import '../widgets/fill_scroll_view.dart';
import '../widgets/player_card.dart';
import '../widgets/user_input_widget.dart';
import 'dictionary_screen.dart';
import 'game_menu_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  static const routeName = '/users';

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  static const _minPlayers = 2;
  static const _maxPlayers = 4;

  final _names = [
    for (var i = 0; i < _minPlayers; i++) TextEditingController(),
  ];

  @override
  void dispose() {
    for (final controller in _names) {
      controller.dispose();
    }
    super.dispose();
  }

  void _delete(TextEditingController controller) {
    setState(() => _names.remove(controller));
    // Its text field still uses it until the end of this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
  }

  void _next({required bool chooseDictionary}) {
    final names = [for (final controller in _names) controller.text];
    if (chooseDictionary) {
      Navigator.of(context)
          .pushReplacementNamed(DictionaryScreen.routeName, arguments: names);
    } else {
      context.read<Game>().startNewGame(names);
      Navigator.of(context).pushReplacementNamed(GameMenuScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final chooseDictionary = !context.watch<ScrabbleDictionary>().remembered;
    final nextNumber = _names.length + 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Dodaj graczy')),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: FillScrollView(
          children: [
            Column(
              children: [
                for (final (i, controller) in _names.indexed)
                  UserInputWidget(
                    i + 1,
                    controller,
                    key: ObjectKey(controller),
                    onDelete: i < _minPlayers
                        ? null
                        : () => _delete(controller),
                  ),
                if (nextNumber <= _maxPlayers)
                  PlayerCard(
                    number: nextNumber,
                    leading: const Icon(Icons.add),
                    title: Text(
                      'Dodaj ${UserInputWidget.adjectives[nextNumber]} gracza',
                      style: const TextStyle(color: Colors.black54),
                    ),
                    onTap: () =>
                        setState(() => _names.add(TextEditingController())),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: FilledButton(
                onPressed: () => _next(chooseDictionary: chooseDictionary),
                child: Text(
                  chooseDictionary ? 'Dalej' : 'Rozpocznij rozgrywkę',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
