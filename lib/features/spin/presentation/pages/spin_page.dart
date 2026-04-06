import 'dart:async';
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:h01_ios/core/index.dart';
import 'package:h01_ios/core/ads/ad_constants.dart';
import 'package:h01_ios/di/dependency_injection.dart';
import 'create_spin_page_details.dart';

class SpinWheel extends StatefulWidget {
  final List<String> items;
  final List<Color> wheelColors;
  final String title;
  final bool sound;
  final bool autoHide;
  final bool isFromGallery;
  final double textSize;
  final double spinTime;
  final int? indexToEdit;
  final String icon;
  final String imageSpin;
  final String imageBackground;

  const SpinWheel({
    super.key,
    required this.items,
    required this.wheelColors,
    required this.title,
    required this.sound,
    required this.autoHide,
    required this.isFromGallery,
    required this.textSize,
    required this.spinTime,
    required this.indexToEdit,
    required this.icon,
    required this.imageSpin,
    required this.imageBackground,
  });

  @override
  _SpinWheelState createState() => _SpinWheelState();
}

class _SpinWheelState extends State<SpinWheel> {
  late StreamController<int> selected;
  late AudioPlayer _audioPlayer;

  int selectedValue = 0;
  String? selectedItem;

  @override
  void initState() {
    super.initState();
    selected = StreamController<int>.broadcast();
    selected.stream.listen((int value) {
      setState(() {
        selectedValue = value;
      });
    });

    _audioPlayer = AudioPlayer();

    // Pre-load ads
    ads.loadInterstitialAd(id: AdIds.interstitialIdSpin);
    ads.loadInterstitialAd(id: AdIds.interstitialIdSave);
  }

  @override
  void dispose() {
    selected.close();
    _audioPlayer.dispose();
    super.dispose();
  }

  void _playSpinSound() async {
    await _audioPlayer.play(AssetSource('sound/spin_sound.mp3'));
  }

  void _stopSpinSound() async {
    await _audioPlayer.stop();
  }

  void _removeSelectedItem() {
    if (widget.items.isNotEmpty) {
      setState(() {
        widget.items.removeAt(selectedValue);
        widget.wheelColors.removeAt(selectedValue);
      });
      if (widget.autoHide != true) {
        Navigator.pop(context);
      }
    }
  }

  Future<void> _deleteWheel(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedWheels = prefs.getString('savedWheels');
    if (savedWheels != null) {
      List<dynamic> wheels = json.decode(savedWheels);
      wheels.removeAt(index);
      await prefs.setString('savedWheels', json.encode(wheels));
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/images/bg_home.png'),
                fit: BoxFit.fill)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: <Widget>[
              SizedBox(height: 0.05.sh),
              Row(
                children: <Widget>[
                  IconButton(
                    icon: SvgPicture.asset(
                      'assets/icons/ic_back.svg',
                    ),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  SizedBox(
                    width: 15.w,
                  ),
                  Text(
                    widget.title != '' ? widget.title : 'Wheel of fortune',
                    style: CustomTextStyles.textWhite20,
                  ),
                  const Spacer(),
                  widget.isFromGallery == true
                      ? Row(
                          children: <Widget>[
                            InkWell(
                                onTap: () async {
                                  await _deleteWheel(widget.indexToEdit!);
                                  Navigator.pop(context, true);
                                },
                                child: SvgPicture.asset(
                                  'assets/icons/ic_delete.svg',
                                )),
                            SizedBox(
                              width: 10.w,
                            ),
                            InkWell(
                                onTap: () async {
                                  ads.showInterstitialAd(
                                    id: AdIds.interstitialIdSave,
                                    onAdClosed: () async {
                                      final result = await Get.to(
                                          () => CreatePinDetailScreen(
                                                colors: widget.wheelColors,
                                                isFromGallery: true,
                                                indexToEdit: widget.indexToEdit,
                                                icon: widget.icon,
                                                imageSpin: widget.imageSpin,
                                                imageBackground:
                                                    widget.imageBackground,
                                              ));
                                      if (result == true) {
                                        setState(() {});
                                      }
                                    },
                                  );
                                },
                                child: SvgPicture.asset(
                                  'assets/icons/ic_edit.svg',
                                )),
                          ],
                        )
                      : Container()
                ],
              ),
              Text(
                selectedItem ?? '',
                style: CustomTextStyles.textWhite35,
              ),
              const SizedBox(height: 40),
              Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  SizedBox(
                    height: 0.4.sh,
                    child: Container(
                      // decoration: BoxDecoration(
                      //     shape: BoxShape.circle,
                      //     image: DecorationImage(
                      //         image: AssetImage(widget.imageSpin))),
                      padding: EdgeInsets.all(45.h),
                      child: FortuneWheel(
                        duration: Duration(
                            milliseconds: widget.spinTime.toInt() * 1000),
                        selected: selected.stream,
                        animateFirst: false,
                        onAnimationEnd: () {
                          setState(() {
                            selectedItem = widget.items[selectedValue];
                          });
                          _showWinnerDialog(widget.items[selectedValue],
                              widget.wheelColors[selectedValue]);
                        },
                        items: <FortuneItem>[
                          for (int i = 0; i < widget.items.length; i++)
                            FortuneItem(
                              style: FortuneItemStyle(
                                color: widget.wheelColors[i],
                                borderWidth: 1,
                                borderColor: Colors.grey.withOpacity(0.2),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.only(left: 40),
                                child: RotatedBox(
                                  quarterTurns: 4,
                                  child: Text(
                                    widget.items[i],
                                    style: CustomTextStyles.textWhite20
                                        .copyWith(fontSize: widget.textSize),
                                  ),
                                ),
                              ),
                            ),
                        ],
                        indicators: [],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 0.5.sh,
                    child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                              image: AssetImage(widget.imageSpin))),
                    ),
                  ),
                  Container(
                      color: Colors.transparent,
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () {
                          ads.showInterstitialAd(
                            id: AdIds.interstitialIdSpin,
                            interval: const Duration(seconds: 45),
                            onAdClosed: () {
                              if (widget.sound == true) {
                                _playSpinSound();
                              }
                              setState(() {
                                selected.add(
                                    Fortune.randomInt(0, widget.items.length));
                              });
                            },
                          );
                        },
                        child: Image.asset(
                          widget.icon,
                          height: 70.h,
                        ),
                        // child: SvgPicture.asset(
                        //   'assets/icons/ic_spin.svg',
                        //   color: AppColors.colorwhite,
                        // ),
                      )),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showWinnerDialog(String winner, Color backgroundColor) {
    _stopSpinSound();
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'We have a winner!',
                  style: CustomTextStyles.textBlack20,
                ),
                Image.asset(
                  'assets/images/bg_spin_winner.png',
                  fit: BoxFit.fitWidth,
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(winner, style: CustomTextStyles.textBlack32),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    InkWell(
                      onTap: () {
                        if (widget.autoHide == true) {
                          if (widget.items.length > 3) {
                            _removeSelectedItem();
                            Navigator.pop(context);
                          } else {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Slice must be larger than 2')),
                            );
                          }
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            gradient: const LinearGradient(colors: <Color>[
                              Color(0XFFF26734),
                              Color(0XFFF1A64C)
                            ])),
                        padding: EdgeInsets.symmetric(
                            horizontal: 50.w, vertical: 10.h),
                        child: Text('OK', style: CustomTextStyles.textWhite16),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    if (!widget.autoHide)
                      InkWell(
                        onTap: () {
                          setState(() {
                            if (widget.items.length > 3) {
                              _removeSelectedItem();
                            } else {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Slice must be larger than 2')),
                              );
                            }
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            color: Colors.white,
                            border: Border.all(
                                width: 1, color: const Color(0XFFF26734)),
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 25.w, vertical: 10.h),
                          child: Text('Remove',
                              style: CustomTextStyles.textBlack16),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
