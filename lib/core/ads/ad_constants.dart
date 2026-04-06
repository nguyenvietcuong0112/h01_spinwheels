import 'package:get/get_utils/get_utils.dart';
import '../constants/app_constants.dart';

class AdIds {
  final String appUnitId;
  final String interstitial;
  final String? nativeLanguage;
  final String? nativeIntro1;
  final String? nativeIntro3;
  final String? interstitialSplash;
  final String? interstitialSave;
  final String? interstitialSpin;
  final String? bannerHome;

  const AdIds({
    required this.appUnitId,
    required this.interstitial,
    this.nativeLanguage,
    this.nativeIntro1,
    this.nativeIntro3,
    this.interstitialSplash,
    this.interstitialSave,
    this.interstitialSpin,
    this.bannerHome,
  });

  static AdIds get _current {
    if (GetPlatform.isAndroid) {
      return env == Environment.prod
          ? AdConstants.androidProd
          : AdConstants.androidTest;
    } else {
      return env == Environment.prod
          ? AdConstants.iosProd
          : AdConstants.iosTest;
    }
  }

  static String get appId => _current.appUnitId;
  static String get nativeIdLanguage => _current.nativeLanguage ?? '';
  static String get nativeIdIntro1 => _current.nativeIntro1 ?? '';
  static String get nativeIdIntro3 => _current.nativeIntro3 ?? '';
  static String get interstitialIdSplash =>
      _current.interstitialSplash ?? _current.interstitial;
  static String get interstitialIdSave =>
      _current.interstitialSave ?? _current.interstitial;
  static String get interstitialIdSpin =>
      _current.interstitialSpin ?? _current.interstitial;
  static String get bannerIdHome => _current.bannerHome ?? '';
}

class AdConstants {
  // ================= ANDROID IDs =================

  static const AdIds androidTest = AdIds(
    appUnitId: 'ca-app-pub-3940256099942544~3347511713',
    interstitial: 'ca-app-pub-3940256099942544/1033173712',
    nativeLanguage: 'ca-app-pub-3940256099942544/2247696110',
    nativeIntro1: 'ca-app-pub-3940256099942544/2247696110',
    nativeIntro3: 'ca-app-pub-3940256099942544/2247696110',
    interstitialSplash: 'ca-app-pub-3940256099942544/1033173712',
    interstitialSave: 'ca-app-pub-3940256099942544/1033173712',
    interstitialSpin: 'ca-app-pub-3940256099942544/1033173712',
    bannerHome: 'ca-app-pub-3940256099942544/6300978111',
  );

  static const AdIds androidProd = AdIds(
    appUnitId: 'ca-app-pub-5535645532626180~1879650651', // Placeholder
    interstitial: 'ca-app-pub-5535645532626180/3486931088', // Placeholder
    nativeLanguage: 'ca-app-pub-5535645532626180/5716684192',
    nativeIntro1: 'ca-app-pub-5535645532626180/1766994615',
    nativeIntro3: 'ca-app-pub-5535645532626180/3800967299',
    interstitialSplash: 'ca-app-pub-5535645532626180/3486931088',
    interstitialSave: 'ca-app-pub-5535645532626180/2679457310',
    interstitialSpin: 'ca-app-pub-5535645532626180/1535419118',
    bannerHome: 'ca-app-pub-5535645532626180/1966663953',
  );

  // ================= IOS IDs =================

  static const AdIds iosTest = AdIds(
    appUnitId: 'ca-app-pub-3940256099942544~1458002511',
    interstitial: 'ca-app-pub-3940256099942544/4411468910',
    nativeLanguage: 'ca-app-pub-3940256099942544/3986624511',
    nativeIntro1: 'ca-app-pub-3940256099942544/3986624511',
    nativeIntro3: 'ca-app-pub-3940256099942544/3986624511',
    interstitialSplash: 'ca-app-pub-3940256099942544/4411468910',
    interstitialSave: 'ca-app-pub-3940256099942544/4411468910',
    interstitialSpin: 'ca-app-pub-3940256099942544/4411468910',
    bannerHome: 'ca-app-pub-3940256099942544/2934735716',
  );

  static const AdIds iosProd = AdIds(
    appUnitId: 'ca-app-pub-3940256099942544~1458002511', // Placeholder
    interstitial: 'ca-app-pub-3940256099942544/4411468910', // Placeholder
    nativeLanguage: 'ca-app-pub-3940256099942544/3986624511',
    nativeIntro1: 'ca-app-pub-3940256099942544/3986624511',
    nativeIntro3: 'ca-app-pub-3940256099942544/3986624511',
    interstitialSplash: 'ca-app-pub-3940256099942544/4411468910',
    interstitialSave: 'ca-app-pub-3940256099942544/4411468910',
    interstitialSpin: 'ca-app-pub-3940256099942544/4411468910',
    bannerHome: 'ca-app-pub-3940256099942544/2934735716',
  );
}
