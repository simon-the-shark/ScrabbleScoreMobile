// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get newGame => 'Nowa gra';

  @override
  String get joinGame => 'Dołącz do gry';

  @override
  String get resumeGame => 'Wznów grę';

  @override
  String resumeGameCount(int count) {
    return 'Wznów grę ($count)';
  }

  @override
  String get unfinishedGames => 'Niedokończone gry';

  @override
  String get sharedGame => 'wspólna gra';

  @override
  String get history => 'Historia';

  @override
  String get settings => 'Ustawienia';

  @override
  String get saving => 'Zapisywanie';

  @override
  String get cancel => 'Anuluj';

  @override
  String get delete => 'Usuń';

  @override
  String get done => 'Gotowe';

  @override
  String get yes => 'Tak';

  @override
  String get no => 'Nie';

  @override
  String get addPlayers => 'Dodaj graczy';

  @override
  String get addPlayer => 'Dodaj gracza';

  @override
  String playerNameLabel(int number) {
    return 'Imię gracza $number';
  }

  @override
  String defaultPlayerName(int number) {
    return '< Gracz $number >';
  }

  @override
  String get next => 'Dalej';

  @override
  String get startGame => 'Rozpocznij rozgrywkę';

  @override
  String get gameLanguage => 'Język gry';

  @override
  String get chooseGameLanguage => 'W jakim języku gracie?';

  @override
  String get appLanguage => 'Język aplikacji';

  @override
  String get systemLanguage => 'Taki jak w telefonie';

  @override
  String get dictionary => 'Słownik';

  @override
  String get dictionarySource => 'Źródło słownika';

  @override
  String get chooseDictionary =>
      'Wybierz słownik, w którym będą sprawdzane słowa';

  @override
  String get dictionaryOnline => 'Słownik online';

  @override
  String get dictionaryDownloaded => 'Pobrany słownik offline';

  @override
  String get dictionaryDownload => 'Pobierz słownik offline';

  @override
  String get dictionaryOff => 'Wyłącz słownik';

  @override
  String get notSureWhich => 'Nie wiesz, który wybrać?';

  @override
  String get learnMore => 'Dowiedz się więcej';

  @override
  String get rememberChoice => 'Zapamiętaj mój wybór';

  @override
  String get changeLater => 'Można potem zmienić w ustawieniach';

  @override
  String get dictionaryInfo =>
      'Słownik jest opcjonalny i podpowiada, czy słowo jest na liście. Pobrany działa najszybciej i nie wymaga internetu. Jeśli nie możesz go pobrać, wybierz słownik online, który sprawdza każde słowo przez internet.';

  @override
  String get dictionaryUnofficial =>
      'To nie jest oficjalna lista turniejowa, więc ostatnie słowo należy do graczy.';

  @override
  String dictionaryCredits(String source, String license) {
    return 'Źródło słów: $source. Licencja: $license.';
  }

  @override
  String get openSourcePage => 'Otwórz stronę źródła';

  @override
  String get downloadTitle => 'Pobieranie słownika';

  @override
  String get download => 'Pobierz';

  @override
  String get downloading => 'Pobieranie';

  @override
  String get unpacking => 'Odpakowywanie';

  @override
  String get downloadWarning =>
      'W przypadku zamknięcia aplikacji postęp pobierania zostanie utracony';

  @override
  String get downloadFailed =>
      'Nie udało się pobrać słownika. Sprawdź połączenie i wolne miejsce.';

  @override
  String get downloadSize => 'Do pobrania: ';

  @override
  String get unpackedSize => 'Po wypakowaniu: ~';

  @override
  String get requiredSpace => 'Wymagana wolna pamięć: ~';

  @override
  String gameTitle(int id) {
    return 'Rozgrywka #$id';
  }

  @override
  String get leaveTitle => 'Przerwać rozgrywkę?';

  @override
  String get leaveContent =>
      'Czy chcesz wyjść? Rozgrywkę można później wznowić.';

  @override
  String get leave => 'Wyjdź';

  @override
  String get keepPlaying => 'Gramy dalej!';

  @override
  String get undoTitle => 'Cofnięcie ruchu';

  @override
  String get undoContent => 'Czy chcesz cofnąć ostatni ruch?';

  @override
  String get undo => 'Cofnij';

  @override
  String get undoMove => 'Cofnij ruch';

  @override
  String get pickPlayer => 'Wybierz gracza, aby doliczyć punkty';

  @override
  String lastMove(String move) {
    return 'Ostatni ruch: $move';
  }

  @override
  String get finishGame => 'Zakończ rozgrywkę';

  @override
  String get unusedTiles => 'Niewykorzystane płytki';

  @override
  String get enterUnusedTiles => 'Wprowadź niewykorzystane płytki';

  @override
  String get showResults => 'Zobacz wyniki';

  @override
  String get results => 'Wyniki';

  @override
  String get historyTitle => 'Historia rozgrywek';

  @override
  String get historyEmpty => 'Twoje rozgrywki będą widoczne tutaj!';

  @override
  String get historyError => 'Błąd wczytywania historii';

  @override
  String deleteTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count rozgrywek?',
      few: 'Usunąć $count rozgrywki?',
      one: 'Usunąć rozgrywkę?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContent => 'Tej operacji nie można cofnąć.';

  @override
  String points(String points) {
    return 'Punkty: $points';
  }

  @override
  String get bonusTitle => 'Premia +50';

  @override
  String get bonusContent =>
      'Czy chcesz dodać premię 50 punktów za wyłożenie wszystkich płytek ze stojaczka podczas jednej tury?';

  @override
  String get enterWord => 'Wpisz ułożone słowo';

  @override
  String get tapTile => 'Kliknij na płytkę, aby dodać premię';

  @override
  String get addWord => 'Dolicz słowo';

  @override
  String get keyboard => 'Klawiatura';

  @override
  String get blank => 'Blank';

  @override
  String multiplierTitle(String letter) {
    return 'Premia pod płytką $letter';
  }

  @override
  String get multiplierNone => 'Brak premii';

  @override
  String get doubleLetter => 'Podwójna premia literowa';

  @override
  String get tripleLetter => 'Potrójna premia literowa';

  @override
  String get doubleWord => 'Podwójna premia słowna';

  @override
  String get tripleWord => 'Potrójna premia słowna';

  @override
  String get dictionaryLoading => 'Ładowanie słownika';

  @override
  String get dictionaryChecking => 'Sprawdzanie w słowniku';

  @override
  String get dictionaryError => 'Błąd słownika';

  @override
  String get wordFound => 'Jest w słowniku';

  @override
  String get wordMissing => 'Brak w słowniku';

  @override
  String get sayWord => 'Powiedz słowo';

  @override
  String get speechUnavailable =>
      'Rozpoznawanie mowy jest niedostępne: brakuje uprawnień lub urządzenie go nie obsługuje.';

  @override
  String get share => 'Udostępnij';

  @override
  String get shareTitle => 'Gra na wielu telefonach';

  @override
  String get shareInfo =>
      'Udostępnij rozgrywkę, a inni dołączą do niej kodem i będą mogli wpisywać słowa ze swoich telefonów. Nie każdy musi dołączać: punkty dowolnego gracza można wpisać z każdego telefonu.';

  @override
  String get gameCode => 'Kod rozgrywki';

  @override
  String get copyCode => 'Kopiuj kod';

  @override
  String joinHint(String joinGame) {
    return 'Na drugim telefonie wybierz „$joinGame” i wpisz ten kod.';
  }

  @override
  String get join => 'Dołącz';

  @override
  String get connected => 'Połączono';

  @override
  String get connecting => 'Łączenie...';

  @override
  String get detachPhone => 'Odłącz ten telefon';

  @override
  String get sessionLost =>
      'Wspólna rozgrywka wygasła. Grasz dalej tylko na tym telefonie.';

  @override
  String get errorInvalid => 'Nieprawidłowy kod lub dane gry.';

  @override
  String get errorUnknownCode => 'Nie ma rozgrywki o takim kodzie.';

  @override
  String get errorConflict =>
      'Ktoś w międzyczasie zmienił stan gry. Sprawdź wyniki i spróbuj ponownie.';

  @override
  String get errorFinished => 'Ta rozgrywka już się zakończyła.';

  @override
  String get errorOffline => 'Brak połączenia z serwerem.';

  @override
  String get errorServer => 'Błąd serwera.';
}
