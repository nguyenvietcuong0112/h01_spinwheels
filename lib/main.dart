import 'dart:ui';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'di/dependency_injection.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'firebase_options.dart';
import 'generated/l10n.dart';
import 'core/services/setting_service.dart';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';

import 'core/constants/app_constants.dart';

// ... other imports ...

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Pass all uncaught "fatal" errors from the framework to Crashlytics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  configureDependencies();
  await configure(env);

  // Initialize Ads
  await ads.init();
  ads.loadInterstitialAd();

  await Get.putAsync(() => SettingService().init());

  runApp(const MyApp());

  await _initAppsflyer();
}

Future<void> _initAppsflyer() async {
  // final appsflyerSdk = getIt<AppsflyerSdk>();
  // await EasyAds.instance.initAppsflyer(appsflyerSdk);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: ScreenUtilInit(
        designSize: const Size(414, 736),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (BuildContext context, Widget? widget) {
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
              overlays: []);
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            initialRoute: '/',
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              BS.delegate,
            ],
            builder: EasyLoading.init(),
            home: const SplashPage(),
            locale: Get.find<SettingService>().currentLocate.value,
            supportedLocales: BS.delegate.supportedLocales,
          );
        },
      ),
    );
  }
}
