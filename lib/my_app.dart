import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/routes/app_pages.dart';
import 'package:flutter_quiz_app_getx/utils/config/app_config.dart';
import 'package:flutter_quiz_app_getx/utils/themes/app_themes.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConfig.appName,
      themeMode: ThemeMode.light,
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      theme: AppThemes.lightTheme,
      debugShowCheckedModeBanner: false,
    );
  }
}
