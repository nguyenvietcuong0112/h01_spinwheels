import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:h01_ios/core/index.dart';
import 'package:h01_ios/core/ads/ad_constants.dart';
import 'package:h01_ios/di/dependency_injection.dart';
import '../../data/models/spin_theme_model.dart';
import '../widgets/pick_color.dart';
import '../widgets/wheel_painter.dart';
import '../controllers/spin_controller.dart';

class CreatePinDetailScreen extends StatelessWidget {
  final List<Color> colors;
  final bool isFromGallery;
  final int? indexToEdit;
  final String icon;
  final String imageSpin;
  final String imageBackground;

  CreatePinDetailScreen({
    super.key,
    required this.colors,
    required this.isFromGallery,
    this.indexToEdit,
    required this.icon,
    required this.imageSpin,
    required this.imageBackground,
  });

  final SpinController controller = Get.put(SpinController());

  @override
  Widget build(BuildContext context) {
    if (isFromGallery && indexToEdit != null) {
      controller.loadWheelDataToEdit(indexToEdit!);
    } else {
      controller.initializeSlices(colors);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.colorIcons,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Wheel',
          style: CustomTextStyles.textBlack20Bold,
        ),
        actions: [
          TextButton(
            child: const Icon(
              Icons.check,
              color: Color(0XFFF24E46),
            ),
            onPressed: () async {
              ads.showInterstitialAd(
                id: AdIds.interstitialIdSave,
                onAdClosed: () async {
                  AppCommon.showLoading();
                  final success = await controller.saveWheelData(
                    isFromGallery: isFromGallery,
                    indexToEdit: indexToEdit,
                    icon: icon,
                    imageSpin: imageSpin,
                    imageBackground: imageBackground,
                  );
                  AppCommon.dismissLoading();
                  if (success) {
                    AppCommon.showSuccess();
                    if (isFromGallery) {
                      Get.back(result: true);
                      Get.back(result: true);
                    } else {
                      Get.back();
                    }
                  }
                },
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: const Color(0XFFEEEBFC)),
                borderRadius: BorderRadius.circular(24),
              ),
              padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Preview',
                    style: CustomTextStyles.textBlack16,
                  ),
                  SizedBox(height: 15.h),
                  Center(
                    child: Screenshot(
                      controller: controller.screenshotController,
                      child: Stack(
                        children: [
                          Container(
                            width: 250,
                            height: 250,
                            padding: EdgeInsets.all(34.h),
                            child: Obx(() => CustomPaint(
                                  painter: WheelPainter(
                                    slices: controller.slices.toList(),
                                    textSize: controller.textSize.value,
                                    sliceRepeat: controller.sliceRepeat.value,
                                    textField: '',
                                    removeItem: () {},
                                  ),
                                )),
                          ),
                          Container(
                            width: 250,
                            height: 250,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage(imageSpin),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: controller.titleController,
                      decoration: InputDecoration(
                        hintText: 'Name Wheel',
                        hintStyle: CustomTextStyles.textGrey16,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(32),
                          borderSide: const BorderSide(
                            color: Color(0XFFEEEBFC),
                            width: 1.0,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Obx(() => _buildSettingSlider(
                          'Text size',
                          controller.textSize.value,
                          8,
                          20,
                          (value) => controller.textSize.value = value,
                        )),
                    Obx(() => _buildSettingSlider(
                          'Spin time',
                          controller.spinTime.value,
                          1,
                          5,
                          (value) => controller.spinTime.value = value,
                          suffix: 'X',
                        )),
                    SizedBox(height: 5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(() => _buildSettingSwitch(
                              'Sound',
                              controller.sound.value,
                              (value) => controller.sound.value = value,
                            )),
                        Obx(() => _buildSettingSwitch(
                              'Tap to stop',
                              controller.tapToStop.value,
                              (value) => controller.tapToStop.value = value,
                            )),
                        Obx(() => _buildSettingSwitch(
                              'Auto hide slice',
                              controller.autoHideSlice.value,
                              (value) => controller.autoHideSlice.value = value,
                            )),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                            width: 1, color: const Color(0XFFEEEBFC)),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: EdgeInsets.symmetric(
                          vertical: 10.h, horizontal: 10.w),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                'Sections',
                                style: CustomTextStyles.textBlack16,
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      'assets/icons/ic_suffle.svg',
                                      color: AppColors.colorIcons,
                                    ),
                                    onPressed: controller.shuffleSlices,
                                  ),
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      'assets/icons/ic_add_slice.svg',
                                      color: AppColors.colorIcons,
                                    ),
                                    onPressed: controller.addSlice,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          _buildSlicesList(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlicesList() {
    return Obx(() => ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.slices.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(vertical: 5.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final selectedColor = await Get.to(() => PickColor(
                            sliceData: controller.slices[index],
                            index: index,
                          ));
                      if (selectedColor is Color) {
                        final slice = controller.slices[index];
                        controller.slices[index] = SliceData(
                          text: slice.text,
                          color: selectedColor,
                          label: slice.label,
                        );
                      }
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: controller.slices[index].color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: controller.textControllers[index],
                      onChanged: (value) {
                        final slice = controller.slices[index];
                        controller.slices[index] = SliceData(
                          text: value,
                          color: slice.color,
                          label: slice.label,
                        );
                      },
                      decoration: InputDecoration(
                        hintText: 'Name Wheel',
                        hintStyle: CustomTextStyles.textGrey16,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(
                            color: Color(0XFFEEEBFC),
                            width: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline_outlined,
                        color: Colors.red),
                    onPressed: () => controller.removeData(index),
                  ),
                ],
              ),
            );
          },
        ));
  }

  Widget _buildSettingSlider(
    String label,
    double value,
    double min,
    double max,
    Function(double) onChanged, {
    String suffix = '',
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: const Color(0XFFEEEBFC)),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      margin: EdgeInsets.symmetric(vertical: 5.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: CustomTextStyles.textBlack16),
              Text('${value.toStringAsFixed(0)}$suffix',
                  style: CustomTextStyles.textBlack16),
            ],
          ),
          SliderTheme(
            data: const SliderThemeData(
              activeTrackColor: Color(0XFF734CD7),
              thumbColor: Color(0XFF734CD7),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSwitch(
    String label,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: const Color(0XFFEEEBFC)),
        borderRadius: BorderRadius.circular(24),
      ),
      width: 0.28.sw,
      height: 0.18.sh,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: CustomTextStyles.textBlack16, maxLines: 2),
          const Spacer(),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: const Color(0XFF7813EC),
          ),
        ],
      ),
    );
  }
}
