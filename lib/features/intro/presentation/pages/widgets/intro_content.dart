import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:h01_ios/core/index.dart';

class IntroContent extends StatelessWidget {
  final String title;
  final String imageUrl;
  final int index;

  const IntroContent({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Image.asset(imageUrl, fit: BoxFit.fill)),
        Padding(
          padding: EdgeInsets.only(
            top: 60.h,
            left: 20,
            right: 20,
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  title,
                  style: CustomTextStyles.textBlack20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
