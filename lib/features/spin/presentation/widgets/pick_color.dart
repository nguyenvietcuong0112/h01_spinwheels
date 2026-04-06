import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/models/spin_theme_model.dart';

class PickColor extends StatefulWidget {
  final SliceData? sliceData;
  final int? index;

  const PickColor({
    super.key,
    this.sliceData,
    this.index,
  });

  @override
  _PickColorState createState() => _PickColorState();
}

class _PickColorState extends State<PickColor> {
  @override
  void initState() {
    super.initState();
  }

  final List<Color> _colorOptions = const <Color>[
    Color(0XFF594EFF),
    Color(0XFFF04F53),
    Color(0XFFCCCAFF),
    Color(0XFF69D177),
    Color(0XFF93D5FF),
    Color(0XFFF0E579),
    Color(0XFF813B9D),
    Color(0XFFB207A6),
    Color(0XFF95F5F0),
    Color(0XFF34C2A4),
    Color(0XFFFF43AE),
    Color(0XFFFFCFE6),
    Color(0XFFFFE485),
    Color(0XFF0A80D8),
    Color(0XFFF698DB),
    Color(0XFFE1EEAF),
    Color(0XFF92D1FF),
    Color(0XFFFFD058),
    Color(0XFFAFDFEE),
    Color(0XFFF5BA33),
    Color(0XFFFFBDD4),
    Color(0XFFFFBDD4),
    Color(0XFFF72967),
    Color(0XFF46C6D7),
    Color(0XFFBCACDD),
    Color(0XFF99D4A8),
    Color(0XFF5A9CFF),
    Color(0XFFFFA900),
    Color(0XFFF52E2E),
    Color(0XFF384EBA),
    Color(0XFF2A2A68),
    Color(0XFF606060),
    Color(0XFFFFFFF5),
    Color(0XFFF1F2F2),
    Color(0XFF000000),
  ];

  Color selectedColor = const Color(0XFF2343D5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.colorIcons,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Pick Colour',
            style: CustomTextStyles.textBlack20Bold,
          ),
          actions: <Widget>[
            TextButton(
              child: const Icon(
                Icons.check,
                color: Color(0XFFF24E46),
              ),
              onPressed: () {
                Navigator.pop(context, selectedColor);
              },
            ),
          ],
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    color: selectedColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.only(left: 10.h),
                  alignment: Alignment.centerLeft,
                ),
                SizedBox(height: 20.h),
                Container(
                  width: 0.95.sw,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0XFFEEEBFC),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(24)),
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 5.w),
                  child: Column(
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          SizedBox(
                            width: 10.w,
                          ),
                          Text('Colour', style: CustomTextStyles.textBlack20),
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Center(
                        child: Wrap(
                          spacing: 10.0,
                          runSpacing: 10.0,
                          children: _colorOptions.map((Color color) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedColor = color;
                                });
                              },
                              child: Container(
                                width: 62.w,
                                height: 62.w,
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: selectedColor == color
                                        ? const Color(0XFFF24E46)
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
