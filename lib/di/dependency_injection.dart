import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:h01_ios/di/dependency_injection.config.dart';
import 'package:ds_ads/ds_ads.dart';
import '../core/ads/ad_constants.dart';
import '../core/constants/app_constants.dart' as app_const;
import '../service/share_preference_service.dart';

final GetIt getIt = GetIt.instance;

AdManager get ads => getIt<AdManager>();

PlatformAdConfig _buildPlatformConfig(AdIds ids) {
  return PlatformAdConfig(
    appId: ids.appUnitId,
    interstitialId: ids.interstitial,
    nativeIdLanguage: ids.nativeLanguage ?? '',
    nativeIdIntro1: ids.nativeIntro1 ?? '',
    nativeIdIntro3: ids.nativeIntro3 ?? '',
    interstitialIdSplash: ids.interstitialSplash ?? ids.interstitial,
    interstitialIdSave: ids.interstitialSave ?? ids.interstitial,
    interstitialIdSpin: ids.interstitialSpin ?? ids.interstitial,
    bannerIdHome: ids.bannerHome ?? '',
  );
}

@injectableInit
Future<void> configure(String environment) async {
  // Register Ads based on environment
  final AdConfig adConfig = AdConfig(
    android: _buildPlatformConfig(AdConstants.androidProd),
    ios: _buildPlatformConfig(AdConstants.iosProd),
    isProd: environment == app_const.Environment.prod,
  );
  getIt.registerSingleton<AdConfig>(adConfig);
  getIt.registerLazySingleton<AdManager>(() => AdManager(adConfig));

  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerSingleton<SharedPreferenceService>(
      SharedPreferenceService(sharedPreferences));

  final AppsFlyerOptions appsFlyerOptions = AppsFlyerOptions(
    afDevKey: 'LikYKU2zUYTct7BoQ7MuJY',
  );

  final AppsflyerSdk appsflyerSdk = AppsflyerSdk(appsFlyerOptions);

  getIt.registerSingleton<AppsflyerSdk>(appsflyerSdk);
}

void configureDependencies() => getIt.init(environment: app_const.env);
