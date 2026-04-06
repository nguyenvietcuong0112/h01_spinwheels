import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../generated/l10n.dart';

class SettingService extends GetxService {
  final Rx<Locale> currentLocate =
      const Locale.fromSubtags(languageCode: 'en').obs;

  late SharedPreferences prefs;

  Future<SettingService> init() async {
    prefs = await SharedPreferences.getInstance();

    final String languageCode = prefs.getString('languageCode') ?? 'en';
    final Locale locale = BS.delegate.supportedLocales.firstWhere(
      (Locale element) => element.languageCode == languageCode,
      orElse: () => const Locale.fromSubtags(languageCode: 'en'),
    );
    currentLocate.value = locale;
    await Get.updateLocale(locale);

    return this;
  }

  Future<void> updateLocale(Locale locale) async {
    final Locale newLocale = BS.delegate.supportedLocales.firstWhere(
      (Locale element) => element.languageCode == locale.languageCode,
      orElse: () => const Locale.fromSubtags(languageCode: 'en'),
    );
    await prefs.setString('languageCode', newLocale.languageCode);
    currentLocate.value = newLocale;
    await Get.updateLocale(newLocale);
  }
}
