import 'dart:io';

class PlatformAdConfig {
  final String appId;
  final String interstitialId;
  final String nativeIdLanguage;
  final String nativeIdIntro1;
  final String nativeIdIntro3;
  final String interstitialIdSplash;
  final String interstitialIdSave;
  final String interstitialIdSpin;
  final String bannerIdHome;

  PlatformAdConfig({
    required this.appId,
    required this.interstitialId,
    required this.nativeIdLanguage,
    required this.nativeIdIntro1,
    required this.nativeIdIntro3,
    required this.interstitialIdSplash,
    required this.interstitialIdSave,
    required this.interstitialIdSpin,
    required this.bannerIdHome,
  });
}

class AdConfig {
  final PlatformAdConfig android;
  final PlatformAdConfig ios;
  final bool isProd;

  AdConfig({
    required this.android,
    required this.ios,
    required this.isProd,
  });

  PlatformAdConfig get _current => Platform.isAndroid ? android : ios;

  String get appId => _current.appId;
  String get interstitialId => _current.interstitialId;
  String get nativeIdLanguage => _current.nativeIdLanguage;
  String get nativeIdIntro1 => _current.nativeIdIntro1;
  String get nativeIdIntro3 => _current.nativeIdIntro3;
  String get interstitialIdSplash => _current.interstitialIdSplash;
  String get interstitialIdSave => _current.interstitialIdSave;
  String get interstitialIdSpin => _current.interstitialIdSpin;
  String get bannerIdHome => _current.bannerIdHome;
}
