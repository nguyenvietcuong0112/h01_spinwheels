import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../core/colors.dart';
import '../../core/text_style.dart';
import '../create_spin/create_spin_page.dart';
import '../create_spin/create_spin_page_details.dart';
import '../spin_page/spin_page.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  _GalleryPageState createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  Future<List<dynamic>> _loadSavedWheels() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedWheels = prefs.getString('savedWheels');
    if (savedWheels != null) {
      return json.decode(savedWheels);
    }
    return [];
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
            children: [
              SizedBox(
                height: 0.05.sh,
              ),
              Row(
                children: [
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/ic_back.svg',
                      color: AppColors.colorwhite,
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  SizedBox(
                    width: 0.25.sw,
                  ),
                  Text(
                    'Gallery',
                    style: CustomTextStyles.textWhite20Bold,
                  ),
                ],
              ),
              Expanded(
                child: FutureBuilder<List<dynamic>>(
                  future: _loadSavedWheels(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Container(
                        alignment: Alignment.topCenter,
                        margin: EdgeInsets.symmetric(
                            horizontal: 0.2.sw, vertical: 0.2.sh),
                        child: Column(
                          children: [
                            Image.asset(
                              'assets/images/nodata.png',
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            // InkWell(
                            //   onTap: () {
                            //     Get.to(()=> CreatePinPage());
                            //   },
                            //   child: Container(
                            //     decoration: BoxDecoration(
                            //       gradient: const LinearGradient(colors: [Color(0XFFF26734),Color(0XFFF1A64C)]),
                            //       borderRadius: BorderRadius.circular(32)
                            //     ),
                            //     padding: EdgeInsets.symmetric(horizontal: 40.w,vertical: 15.h),
                            //     child: Text("Create now", style: CustomTextStyles.textWhite16,),
                            //   ),
                            // )
                          ],
                        ),
                      );
                    }

                    List<dynamic> wheels = snapshot.data!;
                    return GridView.builder(
                      padding: EdgeInsets.only(top: 10.h),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: wheels.length,
                      itemBuilder: (context, index) {
                        Map<String, dynamic> wheel = wheels[index];
                        String base64Image = wheel['image'];
                        Uint8List imageBytes = base64Decode(base64Image);
                        return GestureDetector(
                          onTap: () async {
                            var result = await Get.to(() => SpinWheel(
                                  title: wheel['title'],
                                  items: wheel['slices']
                                      .map<String>(
                                          (slice) => slice['text'].toString())
                                      .toList(),
                                  wheelColors: wheel['slices']
                                      .map<Color>(
                                          (slice) => Color(slice['color']))
                                      .toList(),
                                  sound: wheel['sound'],
                                  autoHide: wheel['auto_hide'],
                                  textSize: wheel['textSize'],
                                  spinTime: wheel['spinTime'],
                                  icon: wheel['icon'],
                                  imageSpin: wheel['imageSpin'],
                                  imageBackground: wheel['imageBackground'],
                                  isFromGallery: true,
                                  indexToEdit: index,
                                ));

                            if (result == true) {
                              setState(() {});
                            }
                          },
                          child: Stack(
                            children: [
                              // ClipRRect(
                              //   child: Image.asset(
                              //     wheel['imageBackground'],
                              //     fit: BoxFit.fitHeight,
                              //   ),
                              // ),
                              Stack(
                                children: [
                                  Container(
                                    margin: EdgeInsets.only(top: 45.h),
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(34)),
                                  ),
                                  Align(
                                      alignment: Alignment.center,
                                      child: Image.memory(
                                        imageBytes,
                                        fit: BoxFit.fill,
                                      )),
                                  Align(
                                    alignment: Alignment.center,
                                    child: Image.asset(
                                      wheel['icon'],
                                      width: 25.w,
                                    ),
                                  )
                                ],
                              ),
                              Container(
                                  margin: EdgeInsets.only(bottom: 10.h),
                                  alignment: Alignment.bottomCenter,
                                  child: Text(
                                    wheel['title'] ?? "",
                                    style: CustomTextStyles.textBlack16,
                                  ))
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
