import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/spin_theme_model.dart';

class SpinController extends GetxController {
  final ScreenshotController screenshotController = ScreenshotController();
  final TextEditingController titleController = TextEditingController();

  final RxList<SliceData> slices = <SliceData>[].obs;
  final RxList<TextEditingController> textControllers =
      <TextEditingController>[].obs;

  final RxDouble textSize = 14.0.obs;
  final RxInt sliceRepeat = 1.obs;
  final RxDouble spinTime = 1.0.obs;

  final RxBool sound = false.obs;
  final RxBool tapToStop = false.obs;
  final RxBool autoHideSlice = false.obs;

  void initializeSlices(List<Color> colors) {
    slices.value = List.generate(
      8,
      (index) => SliceData(
        text: '',
        color: colors[index % colors.length],
        label: '',
      ),
    );
    _updateTextControllers();
  }

  void _updateTextControllers() {
    textControllers.value =
        slices.map((slice) => TextEditingController(text: slice.text)).toList();
  }

  Future<void> loadWheelDataToEdit(int index) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? savedWheels = prefs.getString('savedWheels');
    if (savedWheels != null) {
      final List<dynamic> wheelsList = json.decode(savedWheels);
      final Map<String, dynamic> wheelData = wheelsList[index];

      titleController.text = wheelData['title'];
      sound.value = wheelData['sound'] ?? false;
      autoHideSlice.value = wheelData['auto_hide'] ?? false;

      final List<dynamic> sliceList = wheelData['slices'];
      slices.value = sliceList
          .map((slice) => SliceData(
                text: slice['text'],
                color: Color(slice['color']),
                label: '',
              ))
          .toList();
      _updateTextControllers();
    }
  }

  Future<bool> saveWheelData({
    required bool isFromGallery,
    required int? indexToEdit,
    required String icon,
    required String imageSpin,
    required String imageBackground,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final capturedImage = await screenshotController.capture();

    if (capturedImage != null) {
      final String base64Image = base64Encode(capturedImage);

      final Map<String, dynamic> wheelData = {
        'title': titleController.text,
        'slices': slices
            .map((slice) => {
                  'text': slice.text,
                  'color': slice.color.value,
                })
            .toList(),
        'sound': sound.value,
        'auto_hide': autoHideSlice.value,
        'image': base64Image,
        'spinTime': 5 * spinTime.value,
        'textSize': textSize.value,
        'icon': icon,
        'imageSpin': imageSpin,
        'imageBackground': imageBackground
      };

      final String? savedWheels = prefs.getString('savedWheels');
      final List<dynamic> wheelsList =
          savedWheels != null ? json.decode(savedWheels) : [];

      if (isFromGallery && indexToEdit != null) {
        wheelsList[indexToEdit] = wheelData;
      } else {
        wheelsList.add(wheelData);
      }

      await prefs.setString('savedWheels', json.encode(wheelsList));
      return true;
    }
    return false;
  }

  void removeData(int index) {
    slices.removeAt(index);
    textControllers.removeAt(index);
  }

  void addSlice() {
    slices.add(SliceData(text: '', color: const Color(0XFFFFBDD4), label: ''));
    textControllers.add(TextEditingController(text: ''));
  }

  void shuffleSlices() {
    slices.shuffle();
    _updateTextControllers();
  }
}
