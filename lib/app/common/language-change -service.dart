import 'dart:ui';

import 'package:get/get.dart';

class LanguageService {
  static void changeLanguage(String langCode) {
    var locale = Locale(langCode, langCode.toUpperCase());
    Get.updateLocale(locale);
  }
}
