import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:h01_ios/core/index.dart';
import 'package:ds_ads/ds_ads.dart';
import 'package:h01_ios/core/ads/ad_constants.dart';
import 'package:h01_ios/di/dependency_injection.dart';
import '../../../settings/presentation/pages/language/language_page.dart';
import '../../../auth/presentation/manager/auth_controller.dart';
import '../../../home/presentation/pages/home_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  static Route<dynamic> getRoute(RouteSettings settings) => GetPageRoute(
        page: () => const SplashPage(),
        settings: settings,
      );

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final sharedPreferences = getIt<SharedPreferences>();

  // final _initializationHelper = InitializationHelper();

  @override
  void initState() {
    super.initState();
    // EasyAds.instance.appLifecycleReactor?.setOnSplashScreen(true);
    WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) async {
      // Just initialize the controller without silent sign-in at startup
      Get.put(getIt<AuthController>());
      
      ads.loadInterstitialAd(id: AdIds.interstitialIdSplash);
      _handleNavigate();
    });
  }

  bool isInitializedAds = false;

  // void _showInterAds() {
  //   return EasyAds.instance.showInterstitialAd(
  //     context,
  //     adId: MyAdIdName.interSplash.getId,
  //     onShowed: () async {
  //       Get.back();
  //       _handleNavigate();
  //     },
  //     onFailed: () {
  //       Get.back();
  //       _handleNavigate();
  //     },
  //   );
  // }

  Future<void> _handleNavigate() async {
    // Give it a bit of time to load the ad if it's not ready yet
    final splashId = AdIds.interstitialIdSplash;
    if (ads.isInterstitialAdAllowed(id: splashId) &&
        !ads.isInterstitialAdReady(id: splashId)) {
      int retryCount = 0;
      const int maxRetries = 50; // 5 seconds (50 * 100ms)
      while (
          !ads.isInterstitialAdReady(id: splashId) && retryCount < maxRetries) {
        await Future.delayed(const Duration(milliseconds: 100));
        retryCount++;
      }
    }

    // Show interstitial ad if ready, then navigate
    ads.showInterstitialAd(
      id: AdIds.interstitialIdSplash,
      onAdClosed: () {
        _goToNextPage();
      },
    );
  }

  void _goToNextPage() {
    Get.off(() => const LanguagePage(fromSplash: true));
  }

  bool get isAndroid => GetPlatform.isAndroid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Image.asset('assets/images/logo.png', height: 100.h),
              ),
              SizedBox(height: 12.h),
              Text(
                AppConstants.appName,
                style: CustomTextStyles.textBlack20,
              ),
            ],
          ),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 10,
            child: Column(
              children: [
                CircularProgressIndicator(color: AppColors.appTextColorGrey),
                SizedBox(height: 10.h),
                if (isInitializedAds)
                  Text(
                    "Loading",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.appTextColorGrey,
                    ),
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
