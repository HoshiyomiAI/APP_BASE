import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'langs/en_US.dart';
import 'langs/zh_CN.dart';

class TranslationService extends Translations {
  static Locale? get locale => Get.deviceLocale;
  static const fallbackLocale = Locale('en', 'US');

  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUS,
        'zh_CN': zhCN,
      };

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString('language');
    if (savedLang != null && savedLang.isNotEmpty) {
      final parts = savedLang.split('_');
      if (parts.length == 2) {
        Get.updateLocale(Locale(parts[0], parts[1]));
      }
    }
  }

  static Future<void> changeLocale(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', langCode);
    final parts = langCode.split('_');
    if (parts.length == 2) {
      Get.updateLocale(Locale(parts[0], parts[1]));
    }
  }

  static Locale getInitialLocale(String? savedLang) {
    if (savedLang != null && savedLang.isNotEmpty) {
      final parts = savedLang.split('_');
      if (parts.length == 2) {
        return Locale(parts[0], parts[1]);
      }
    }
    return locale ?? fallbackLocale;
  }
}
