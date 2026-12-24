import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class DictionarySourcesInfoPopup extends StatelessWidget {
  const DictionarySourcesInfoPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Słownik scrabble'),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Słownik jest opcjonalną funkcją aplikacji, dzięki której dostajesz informacje o dopuszczalności wyrazów. Najlepszą wydajność, niezawodność i niezależność zapewnia pobranie lokalnego słownika, lecz w przypadku braku tej możliwości, można skorzystać ze słownika online, który sprawdza pojedyncze słowa w internecie.',
          ),
          const SizedBox(height: 5),
          const Text(
            'Baza wyrazów pochodzi ze strony sjp.pl z dnia 23.07.2020 r.',
          ),
          TextButton(
            onPressed: () => launchUrl(
              Uri.https('sjp.pl', '/sl/growy/'),
              mode: LaunchMode.externalApplication,
            ),
            child: const Text('Otwórz sjp.pl'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
