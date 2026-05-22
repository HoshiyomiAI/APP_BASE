import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'routes/app_pages.dart';
import 'core/theme/app_theme.dart';
import 'core/i18n/translation_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 获取保存的主题设置和语言设置
  final prefs = await SharedPreferences.getInstance();
  final isDarkMode = prefs.getBool('isDarkMode');
  ThemeMode initialThemeMode = ThemeMode.system;
  if (isDarkMode != null) {
    initialThemeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }
  
  final savedLang = prefs.getString('language');

  runApp(MyApp(
    initialThemeMode: initialThemeMode,
    initialLocale: TranslationService.getInitialLocale(savedLang),
  ));
}

class MyApp extends StatelessWidget {
  final ThemeMode initialThemeMode;
  final Locale initialLocale;

  const MyApp({
    super.key, 
    required this.initialThemeMode,
    required this.initialLocale,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'App Base',
      translations: TranslationService(),
      locale: initialLocale,
      fallbackLocale: TranslationService.fallbackLocale,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: initialThemeMode,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
