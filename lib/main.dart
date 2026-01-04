import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tijori/routs/route_strings.dart';
import 'package:tijori/routs/routes.dart';
import 'package:tijori/screens/splash/splash_screen.dart';

import 'constants/languages.dart';
import 'constants/local_storage.dart';
import 'controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  // Initialize AuthController globally
  Get.put(AuthController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  static bool isCommercial=false;


    MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final String? localeCode = LocalStorage().getSavedLocale();

    Locale initialLocale = localeCode == 'ar'
        ? const Locale('ar', 'SA')
        : localeCode == 'en'
        ? const Locale('en', 'US')
        : Get.deviceLocale ?? const Locale('en', 'US');

    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GetMaterialApp(
        locale: initialLocale,
        translations: Languages(),
        fallbackLocale: const Locale('en', 'US'),
        debugShowCheckedModeBanner: false,
        title: 'Tijori',
        initialRoute: RouteStrings.splashScreen,
        getPages: Routes.pages,
        builder: (context, child) {
          // Determine text direction based on locale
          final locale = Get.locale ?? initialLocale;
          final textDirection = locale.languageCode == 'ar'
              ? TextDirection.rtl
              : TextDirection.ltr;

          return Directionality(
            textDirection: textDirection,
            child: child!,
          );
        },
      ),
    );
  }
}

