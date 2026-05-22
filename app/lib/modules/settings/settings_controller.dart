import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/i18n/translation_service.dart';
import '../../core/utils/toast_util.dart';

class SettingsController extends GetxController {
  final _prefs = SharedPreferences.getInstance();
  
  final isDarkMode = false.obs;
  final cacheSize = '0.00 MB'.obs;
  final currentLanguage = 'zh_CN'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
    _calculateCache();
  }

  Future<void> _loadSettings() async {
    final prefs = await _prefs;
    // 加载主题
    final isDark = prefs.getBool('isDarkMode');
    if (isDark != null) {
      isDarkMode.value = isDark;
    } else {
      isDarkMode.value = Get.isDarkMode;
    }
    
    // 加载语言
    final lang = prefs.getString('language');
    if (lang != null && lang.isNotEmpty) {
      currentLanguage.value = lang;
    } else {
      final deviceLocale = Get.deviceLocale;
      if (deviceLocale != null) {
        currentLanguage.value = '${deviceLocale.languageCode}_${deviceLocale.countryCode}';
      }
    }
  }

  Future<void> toggleTheme(bool value) async {
    isDarkMode.value = value;
    Get.changeThemeMode(value ? ThemeMode.dark : ThemeMode.light);
    final prefs = await _prefs;
    await prefs.setBool('isDarkMode', value);
  }
  
  Future<void> changeLanguage(String langCode) async {
    currentLanguage.value = langCode;
    await TranslationService.changeLocale(langCode);
    Get.back(); // 关闭底部弹窗
  }

  String get currentLanguageText {
    return currentLanguage.value == 'zh_CN' ? '简体中文' : 'English';
  }

  Future<void> _calculateCache() async {
    // 模拟计算缓存
    await Future.delayed(const Duration(milliseconds: 500));
    cacheSize.value = '12.5 MB';
  }

  Future<void> clearCache() async {
    ToastUtil.showLoading();
    await Future.delayed(const Duration(seconds: 1));
    cacheSize.value = '0.00 MB';
    ToastUtil.hideLoading();
    ToastUtil.showSuccess('cache_cleared'.tr);
  }
}