import 'package:easy_localization/easy_localization.dart';

import '../gen/locale_keys.g.dart';
import 'app_constants.dart';

final class Validator {
  Validator._();

  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return LocaleKeys.validator_required.tr();
    }
    return null;
  }

  static String? email(String? value) {
    final requiredError = required(value);
    if (requiredError != null) return requiredError;
    if (!RegExp(AppRegExpText.kRegExpEmail).hasMatch(value!.trim())) {
      return LocaleKeys.validator_email.tr();
    }
    return null;
  }
}
