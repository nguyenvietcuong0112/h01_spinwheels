import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart' as rootBundle;
import 'package:h01_ios/page/home_page/template.dart';

import '../../core/colors.dart';
import '../../core/text_style.dart';
import '../../di/dependency_injection.dart';
import '../../service/share_preference_service.dart';
import '../create_spin/create_spin_page.dart';
import '../gallery_spin/gallery_spin_page.dart';
import '../settings/settings.dart';
import '../spin_page/spin_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Template>> templates;


  @override
  void initState() {
    super.initState();
    templates = loadTemplates();
  }

  Future<List<Template>> loadTemplates() async {
    try {
      final jsonString =
          await rootBundle.rootBundle.loadString('assets/data/data.json');
      final List<dynamic> jsonData = json.decode(jsonString);
      return jsonData.map((json) => Template.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/bg_home.png'),
                fit: BoxFit.fill)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               SizedBox(
                height: 0.05.sh,
              ),
              Row(
                children: [
                  Text(
                    "Spin Wheel Roulette",
                    style: CustomTextStyles.textWhite26,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Get.to(() => const SettingsPage());
                    },
                    child: SvgPicture.asset(
                      'assets/icons/ic_settings.svg',
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(() => CreatePinPage());
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image:
                                  AssetImage('assets/images/bg_create_pin.png'),
                              fit: BoxFit.fill)),
                      padding: EdgeInsets.symmetric(vertical: 60.h),
                      // child: Center(
                      //     child: Text(
                      //       "Create Spin",
                      //       style: CustomTextStyles.textWhite20,
                      //     ))
                    ),
                  ),
                  SizedBox(height: 10.h),
                  InkWell(
                    onTap: () {
                      Get.to(() => const GalleryPage());
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/bg_spin_gallery.png'),
                              fit: BoxFit.fill)),
                      padding: EdgeInsets.symmetric(vertical: 60.h),
                      // child: Center(
                      //     child: Text(
                      //       "Spin Gallery",
                      //       style: CustomTextStyles.textWhite20,
                      //     ))
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // _isFullAds ? EasyNativeAd(
              //   factoryId:  MyAdIdName.nativeHome,
              //   adId: MyAdIdName.nativeHome.getId,
              //   height: AdDimen.mediumNativeAdHeight,
              //   key: UniqueKey(),
              // ) : Container(),
              Text(
                "Template",
                style: CustomTextStyles.textWhite20Bold,
              ),
              const SizedBox(height: 10),
              Expanded(
                  child: FutureBuilder<List<Template>>(
                future: templates,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return const Center(child: Text('Error loading templates'));
                  } else if (snapshot.hasData) {
                    final templates = snapshot.data!;
                    return GridView.builder(
                      padding: EdgeInsets.only(bottom: 60.h),
                      itemCount: templates.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 10,
                              childAspectRatio: 0.9),
                      itemBuilder: (context, index) {
                        final template = templates[index];
                        return InkWell(
                          onTap: () {
                            Get.to(() => SpinWheel(
                                items: template.items,
                                wheelColors: template.wheelColors,
                                title: template.title,
                                sound: true,
                                autoHide: false,
                                isFromGallery: false,
                                spinTime: 5,
                                textSize: 16,
                                indexToEdit: null,
                                icon: template.icon,
                                imageSpin: template.imageBackground,
                                imageBackground: template.imageItem));
                          },
                          child: _buildSpinTemplate(template),
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text('No templates found'));
                  }
                },
              )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpinTemplate(Template template) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(template.image), fit: BoxFit.fill)),
    );
  }
}
