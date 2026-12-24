import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../helpers/session_api.dart';
import '../models/word_tile.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Texts which depend on more than a translation.
extension L10n on AppLocalizations {
  String date(DateTime date) => DateFormat.yMMMd(localeName).format(date);
  String dateTime(DateTime date) =>
      DateFormat.yMMMd(localeName).add_Hm().format(date);
  String megabytes(num value) =>
      '${NumberFormat('0.#', localeName).format(value)} MB';

  String multiplier(Multiplier multiplier) => switch (multiplier) {
    Multiplier.none => multiplierNone,
    Multiplier.x2Letter => doubleLetter,
    Multiplier.x3Letter => tripleLetter,
    Multiplier.x2Word => doubleWord,
    Multiplier.x3Word => tripleWord,
  };

  String sessionProblem(SessionProblem problem) => switch (problem) {
    SessionProblem.invalid => errorInvalid,
    SessionProblem.unknownCode => errorUnknownCode,
    SessionProblem.conflict => errorConflict,
    SessionProblem.finished => errorFinished,
    SessionProblem.offline => errorOffline,
    SessionProblem.server => errorServer,
  };
}
