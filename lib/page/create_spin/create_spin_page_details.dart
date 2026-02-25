import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:h01_ios/page/create_spin/widget/pick_color.dart';
import 'package:h01_ios/page/create_spin/widget/wheel_painter.dart';

import '../../core/colors.dart';
import '../../core/text_style.dart';
import '../../model/spin_theme_model.dart';

class CreatePinDetailScreen extends StatefulWidget {
  final List<Color> colors;
  final bool isFromGallery;
  final int? indexToEdit;
  final String icon;
  final String imageSpin;
  final String imageBackground;

  const CreatePinDetailScreen(
      {super.key,
      required this.colors,
      required this.isFromGallery,
      this.indexToEdit,
      required this.icon,
      required this.imageSpin,
      required this.imageBackground});

  @override
  _CreatePinDetailScreenState createState() => _CreatePinDetailScreenState();
}

class _CreatePinDetailScreenState extends State<CreatePinDetailScreen> {
  ScreenshotController screenshotController = ScreenshotController();

  late List<TextEditingController> _textControllers;

  void _initializeTextControllers() {
    _textControllers = _slices
        .map((slice) => TextEditingController(text: slice.text))
        .toList();
  }

  final TextEditingController _titleController = TextEditingController();
  double _textSize = 14;
  int _sliceRepeat = 1;
  double _spinTime = 1;
  String textField = '';

  bool _sound = false;
  bool _tapToStop = false;
  bool _autoHideSlice = false;
  late List<SliceData> _slices = [];
  int _initSliceLength = 1;

  @override
  void initState() {
    super.initState();
    if (widget.isFromGallery && widget.indexToEdit != null) {
      _loadWheelDataToEdit(widget.indexToEdit!);
    } else {
      _initializeSlices();
      _initializeTextControllers();
    }
  }

  void _loadWheelDataToEdit(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedWheels = prefs.getString('savedWheels');
    if (savedWheels != null) {
      List<dynamic> wheelsList = json.decode(savedWheels);
      Map<String, dynamic> wheelData = wheelsList[index];

      _titleController.text = wheelData['title'];
      _sound = wheelData['sound'] ?? false;
      _autoHideSlice = wheelData['auto_hide'] ?? false;

      List<dynamic> sliceList = wheelData['slices'];
      _slices = sliceList
          .map((slice) => SliceData(
                text: slice['text'],
                color: Color(slice['color']),
                label: '',
              ))
          .toList();
      _textControllers = _slices
          .map((slice) => TextEditingController(text: slice.text))
          .toList();

      _initSliceLength = _slices.length;
      setState(() {});
    }
  }

  void _initializeSlices() {
    _slices = List.generate(
      8,
      (index) => SliceData(
        text: '',
        color: widget.colors[index % widget.colors.length],
        label: '',
      ),
    );

    _initSliceLength = _slices.length;
  }

  void _saveWheelData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final capturedImage = await screenshotController.capture();

    if (capturedImage != null) {
      String base64Image = base64Encode(capturedImage);

      Map<String, dynamic> wheelData = {
        'title': _titleController.text,
        'slices': _slices
            .map((slice) => {
                  'text': slice.text,
                  'color': slice.color.value,
                })
            .toList(),
        'sound': _sound,
        'auto_hide': _autoHideSlice,
        'image': base64Image,
        'spinTime': 5 * _spinTime,
        'textSize': _textSize,
        'icon': widget.icon,
        'imageSpin': widget.imageSpin,
        'imageBackground': widget.imageBackground
      };

      String? savedWheels = prefs.getString('savedWheels');
      List<dynamic> wheelsList =
          savedWheels != null ? json.decode(savedWheels) : [];

      if (widget.isFromGallery && widget.indexToEdit != null) {
        wheelsList[widget.indexToEdit!] = wheelData;
      } else {
        wheelsList.add(wheelData);
      }

      prefs.setString('savedWheels', json.encode(wheelsList));
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(widget.isFromGallery
            ? 'Wheel updated successfully!'
            : 'Wheel saved successfully!')));

    if (widget.isFromGallery) {
      Navigator.of(context).pop(true);
      Navigator.of(context).pop(true);
    } else {
      Navigator.pop(context);
    }
  }

  void removeData(int index) {
    _slices.removeAt(index);

    _initSliceLength = _slices.length ~/ _sliceRepeat.toInt();

    _sliceRepeat = 1;
  }

  @override
  Widget build(BuildContext context) {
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
            onPressed: () {
              _saveWheelData();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              child: Container(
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
                    SizedBox(
                      height: 15.h,
                    ),
                    Center(
                      child: Screenshot(
                        controller: screenshotController,
                        child: Stack(
                          children: [
                            Container(
                              width: 250,
                              height: 250,
                              padding: EdgeInsets.all(34.h),
                              child: CustomPaint(
                                painter: WheelPainter(
                                    slices: _slices,
                                    textSize: _textSize,
                                    sliceRepeat: _sliceRepeat,
                                    textField: textField,
                                    removeItem: () => removeData),
                              ),
                            ),
                            Container(
                              width: 250,
                              height: 250,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: AssetImage(widget.imageSpin))),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: 'Name Wheel',
                        hintStyle: CustomTextStyles.textGrey16,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(32),
                          borderSide: const BorderSide(
                              color: Color(0XFFEEEBFC), width: 1.0),
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSettingSlider(
                          'Text size',
                          _textSize,
                          8,
                          20,
                          (value) {
                            setState(() => _textSize = value);
                          },
                        ),
                        // _buildSettingSlider(
                        //     'Slice repeat', _sliceRepeat.toDouble(), 1, 5,
                        //     (value) {
                        //   setState(() {
                        //     _sliceRepeat = value.roundToDouble().toInt();
                        //     List<Color> colorsFromWidget = widget.colors;
                        //     List<SliceData> repeatedSlices = List.generate(
                        //         _initSliceLength * _sliceRepeat, (index) {
                        //       int textIndex = index % _initSliceLength;
                        //
                        //       return SliceData(
                        //         text: _slices[textIndex].text,
                        //         color: colorsFromWidget[
                        //             index % colorsFromWidget.length],
                        //         label: '',
                        //       );
                        //     });
                        //     // _slices.addAll(repeatedSlices);
                        //     _slices = [...repeatedSlices];
                        //   });
                        // }),
                        _buildSettingSlider(
                          'Spin time',
                          _spinTime,
                          1,
                          5,
                          (value) {
                            setState(() {
                              _spinTime = value;
                            });
                          },
                          suffix: 'X',
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildSettingSwitch(
                          'Sound',
                          _sound,
                          (value) => setState(() => _sound = value),
                        ),
                        _buildSettingSwitch(
                          'Tap to stop',
                          _tapToStop,
                          (value) => setState(() => _tapToStop = value),
                        ),
                        _buildSettingSwitch(
                          'Auto hide slice',
                          _autoHideSlice,
                          (value) => setState(() => _autoHideSlice = value),
                        ),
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
                                    onPressed: () {
                                      setState(() {
                                        _slices.shuffle();
                                      });
                                    },
                                  ),
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      'assets/icons/ic_add_slice.svg',
                                      color: AppColors.colorIcons,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _slices.add(SliceData(
                                            text: '',
                                            color: Color(0XFFFFBDD4),
                                            label: ''));
                                        _textControllers.add(TextEditingController(text: ""));

                                      },);
                                      // Implement add slice functionality
                                    },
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
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _slices.length,
      itemBuilder: (context, index) {
        // final TextEditingController textController = TextEditingController(
        //     text: _slices[index].text.isEmpty
        //         ? _slices[index].label
        //         : _slices[index].text);

        return GestureDetector(
          onTap: () async {
            final selectedColor = await Get.to(() => PickColor(
                  sliceData: _slices[index],
                  index: index,
                ));

            if (selectedColor != null && selectedColor is Color) {
              setState(() {
                _slices[index].color = selectedColor;
              });
            }
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: _slices[index].color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _textControllers[index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Name Wheel',
                      hintStyle: CustomTextStyles.textGrey16,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: const BorderSide(
                            color: Color(0XFFEEEBFC), width: 1.0),
                      ),
                    ),
                    onChanged: (value) {
                      textField;
                      setState(() {
                        _slices[index] = SliceData(
                          text: value,
                          color: _slices[index].color,
                          label: _slices[index].label,
                        );
                      });
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline_outlined,
                      color: Colors.red),
                  onPressed: () {
                    setState(() {
                      removeData(index);
                    });
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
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
              Text(
                label,
                style: CustomTextStyles.textBlack16,
              ),
              Text(
                '${value.toStringAsFixed(0)}$suffix',
                style: CustomTextStyles.textBlack16,
              ),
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
      width: 0.3.sw,
      height: 0.18.sh,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: CustomTextStyles.textBlack16,
          ),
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
