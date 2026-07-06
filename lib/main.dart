import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';

import 'app/common/AppTranslations.dart';
import 'app/common/theme_data.dart';
import 'app/routes/app_pages.dart';
import 'app/data/apis/dio_client/dio_client.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();

  // Initialise Dio HTTP client (must be done before any API call)
  DioClient.instance.init();

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Colors.white,
  ));





  runApp(
    GetMaterialApp(
      title: "Application",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL,
      //home: MainScreen(),
      theme: MThemeData.themeData(),
      fallbackLocale: const Locale('en', 'US'),
      getPages: AppPages.routes,
    ),
  );
}
