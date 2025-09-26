import 'package:flutter/widgets.dart';
import 'package:food_delivery/l10n/gen/app_localizations.dart';

export 'package:food_delivery/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
