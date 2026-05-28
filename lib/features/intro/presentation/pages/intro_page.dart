import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:preload_page_view/preload_page_view.dart';
import 'package:ds_ads/ds_ads.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../../core/ads/ad_constants.dart';
import '../../../../core/index.dart';
import '../../../../di/dependency_injection.dart';
import '../../../auth/presentation/manager/auth_controller.dart';
import '../../../auth/presentation/pages/login_screen.dart';
import 'widgets/intro_content.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  static Route<dynamic> getRoute(RouteSettings settings) => GetPageRoute(
        page: () => const IntroPage(),
        settings: settings,
      );

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final preloadController = PreloadPageController();
  int currentPage = 0;

  late final List<Widget> pages;
  bool isShowNextButton = false;

  @override
  void initState() {
    preloadController.addListener(() {
      if (preloadController.page?.round() != currentPage) {
        setState(() {
          currentPage = preloadController.page!.round();
        });
      }
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    pages = [
      IntroContent(
        title: '',
        imageUrl: 'assets/images/intro_1.png',
        index: 0,
      ),
      IntroContent(
        title: '',
        imageUrl: 'assets/images/intro_2.png',
        index: 1,
      ),
      IntroContent(
        title: '',
        imageUrl: 'assets/images/intro_3.png',
        index: 2,
      ),
      IntroContent(
        title: '',
        imageUrl: 'assets/images/intro_4.png',
        index: 3,
      ),
    ];
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            PreloadPageView(
              physics: const NeverScrollableScrollPhysics(),
              preloadPagesCount: 4,
              controller: preloadController,
              children: pages,
            ),
            Positioned(
              bottom: 20.h,
              left: 0,
              right: 0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Previous Button
                        currentPage == 0
                            ? const SizedBox(width: 80)
                            : InkWell(
                                onTap: () {
                                  preloadController.previousPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    "Previous",
                                    style: CustomTextStyles.textGrey16,
                                  ),
                                ),
                              ),

                        // Indicators
                        Row(
                          children: List.generate(4, (index) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 8,
                              width: currentPage == index ? 24 : 8,
                              decoration: BoxDecoration(
                                color: currentPage == index
                                    ? AppColors.lightPrimaryColor
                                    : Colors.grey.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),

                        // Next / Start Button
                        Obx(
                          () => ads.isInterstitialAdLoading.value
                              ? const SizedBox(
                                  width: 80,
                                  height: 40,
                                  child: Center(
                                    child: SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    ),
                                  ),
                                )
                              : InkWell(
                                  onTap: () {
                                    if (currentPage == 3) {
                                      final authController = Get.find<AuthController>();
                                      if (authController.currentUser.value != null) {
                                        Get.offAll(() => const HomePage());
                                      } else {
                                        Get.offAll(() => const LoginScreen());
                                      }
                                    } else {
                                      preloadController.nextPage(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        curve: Curves.easeInOut,
                                      );
                                    }
                                  },
                                  child: Container(
                                    width: 80,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightPrimaryColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(
                                      child: Text(
                                        currentPage == 3 ? "Start" : "Next",
                                        style: CustomTextStyles.textWhite16,
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                  if (currentPage == 0 || currentPage == 2) ...[
                    const SizedBox(height: 10),
                    NativeAdView(
                      id: currentPage == 0
                          ? AdIds.nativeIdIntro1
                          : AdIds.nativeIdIntro3,
                      factoryId: 'listTile',
                    ),
                  ] else
                    SizedBox(
                        height: 100
                            .h), // Placeholder to keep button position stable
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
