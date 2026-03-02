import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';
import 'di/dependency_injection.dart';
import 'features/splash/presentation/pages/splash_page.dart';
import 'firebase_options.dart';
import 'generated/l10n.dart';
import 'core/services/setting_service.dart';

const String env = Environment.dev;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  configureDependencies();
  await configure(env);
  await Get.putAsync(() => SettingService().init());

  runApp(const MyApp());

  await _initAppsflyer();
}

Future<void> _initAppsflyer() async {
  final appsflyerSdk = getIt<AppsflyerSdk>();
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
        builder: (context, widget) {
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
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

