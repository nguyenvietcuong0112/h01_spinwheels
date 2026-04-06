import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:h01_ios/core/index.dart';
import 'package:h01_ios/core/ads/ad_constants.dart';
import 'package:h01_ios/di/dependency_injection.dart';
import 'create_spin_page_details.dart';

class CreatePinPage extends StatelessWidget {
  final List<Map<String, String>> themes = <Map<String, String>>[
    <String, String>{
      'name': 'Style 1',
      'icon': 'assets/images/bg_circle1.png',
      'image': 'assets/images/bg_spin1.png',
      'imageSpin': 'assets/images/bg_circle_spin1.png'
    },
    <String, String>{
      'name': 'Style 2',
      'icon': 'assets/images/bg_circle2.png',
      'image': 'assets/images/bg_spin3.png',
      'imageSpin': 'assets/images/bg_circle_spin10.png'
    },
    <String, String>{
      'name': 'Style 3',
      'icon': 'assets/images/bg_circle3.png',
      'image': 'assets/images/bg_spin2.png',
      'imageSpin': 'assets/images/bg_circle_spin2.png'
    },
    <String, String>{
      'name': 'Style 4',
      'icon': 'assets/images/bg_circle4.png',
      'image': 'assets/images/bg_spin4.png',
      'imageSpin': 'assets/images/bg_circle_spin4.png'
    },
    <String, String>{
      'name': 'Style 5',
      'icon': 'assets/images/bg_circle5.png',
      'image': 'assets/images/bg_spin5.png',
      'imageSpin': 'assets/images/bg_circle_spin5.png'
    },
    <String, String>{
      'name': 'Style 6',
      'icon': 'assets/images/bg_circle6.png',
      'image': 'assets/images/bg_spin6.png',
      'imageSpin': 'assets/images/bg_circle_spin6.png'
    },
    <String, String>{
      'name': 'Style 7',
      'icon': 'assets/images/bg_circle7.png',
      'image': 'assets/images/bg_spin7.png',
      'imageSpin': 'assets/images/bg_circle_spin7.png'
    },
    <String, String>{
      'name': 'Style 8',
      'icon': 'assets/images/bg_circle8.png',
      'image': 'assets/images/bg_spin8.png',
      'imageSpin': 'assets/images/bg_circle_spin8.png'
    },
    <String, String>{
      'name': 'Style 9',
      'icon': 'assets/images/bg_circle9.png',
      'image': 'assets/images/bg_spin9.png',
      'imageSpin': 'assets/images/bg_circle_spin9.png'
    },
    <String, String>{
      'name': 'Style 10',
      'icon': 'assets/images/bg_circle10.png',
      'image': 'assets/images/bg_spin10.png',
      'imageSpin': 'assets/images/bg_circle_spin3.png'
    },
  ];

  final List<List<Color>> colorOptions = <List<Color>>[
    <Color>[const Color(0XFFB207A6), const Color(0XFFF8CB02)],
    <Color>[
      const Color(0XFFF52E2E),
      const Color(0XFFF0E579),
    ],
    <Color>[
      const Color(0XFF384EBA),
      const Color(0XFFFFFFF5),
      const Color(0XFF5A9CFF),
      const Color(0XFFF52E2E),
      const Color(0XFF93D5FF)
    ],
    <Color>[
      const Color(0XFFFFA900),
      const Color(0XFFFFF08E),
    ],
    <Color>[const Color(0XFF2F92B0), const Color(0XFFF1F2F2)],
    <Color>[
      const Color(0XFF813B9D),
      const Color(0XFFF52E2E),
      const Color(0XFFF5BA33),
      const Color(0XFFF0E579),
    ],
    <Color>[
      const Color(0XFF606060),
      const Color(0XFFF1F2F2),
    ],
    <Color>[
      const Color(0XFF93D5FF),
      const Color(0XFFF0E579),
      const Color(0XFFF52E2E),
      const Color(0XFF813B9D),
      const Color(0XFF0A80D8),
      const Color(0XFF69D177),
    ],
    <Color>[
      const Color(0XFF813B9D),
      const Color(0XFF93D5FF),
    ],
    <Color>[
      const Color(0XFFF52E2E),
      const Color(0XFFF0E579),
    ],
  ];

  CreatePinPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     'Create Spin',
      //     style: CustomTextStyles.textBlack20,
      //   ),
      //   leading: IconButton(
      //     icon: SvgPicture.asset(
      //       'assets/icons/ic_back.svg',
      //       color: AppColors.colorBlack,
      //     ),
      //     onPressed: () => Navigator.of(context).pop(),
      //   ),
      // ),
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/bg_home.png'),
                fit: BoxFit.fill)),
        child: Column(
          children: <Widget>[
            SizedBox(height: 0.05.sh),
            Row(
              children: <Widget>[
                IconButton(
                  icon: SvgPicture.asset(
                    'assets/icons/ic_back.svg',
                    color: AppColors.colorwhite,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                SizedBox(width: 0.18.sw),
                Text(
                  'Create Spin',
                  style: CustomTextStyles.textWhite20Bold,
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemCount: themes.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      ads.loadInterstitialAd(id: AdIds.interstitialIdSave);
                      Get.to(() => CreatePinDetailScreen(
                            colors: colorOptions[index],
                            isFromGallery: false,
                            icon: themes[index]['icon']!,
                            imageSpin: themes[index]['imageSpin']!,
                            imageBackground: themes[index]['image']!,
                          ));
                    },
                    child: Stack(
                      children: <Widget>[
                        SizedBox(
                          child: ClipRRect(
                            child: Image.asset(
                              themes[index]['image']!,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                        Container(
                            margin: EdgeInsets.only(bottom: 20.h),
                            alignment: Alignment.bottomCenter,
                            child: Text(
                              'Style ${index + 1}',
                              style: CustomTextStyles.textBlack16,
                            ))
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
