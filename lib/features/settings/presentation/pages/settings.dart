import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:h01_ios/core/index.dart';
import 'language/language_page.dart';
import '../../../auth/presentation/manager/auth_controller.dart';
import '../../../auth/presentation/pages/login_screen.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => SettingsPageState();
}

class SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.colorwhite,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.colorwhite,
          title: Text(
            'Setting',
            style: CustomTextStyles.textBlack20,
          ),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: AppColors.colorIcons,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: appBody(),
      ),
    );
  }

  appBody() {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const LanguagePage(
                          fromSplash: false,
                        ));
                  },
                  child: _item('assets/icons/ic_language.svg', 'Language'),
                ),
                const SizedBox(height: 20),
                const Divider(
                  color: Color(0XFFEAECF0),
                  height: 1,
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    _shareApp();
                  },
                  child: _item('assets/icons/ic_share.svg', 'Share app'),
                ),
                const SizedBox(height: 20),
                const Divider(
                  color: Color(0XFFEAECF0),
                  height: 1,
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    openPrivacy();
                  },
                  child: _item('assets/icons/ic_policy.svg', 'Policy'),
                ),
                const SizedBox(height: 20),
                const Divider(
                  color: Color(0XFFEAECF0),
                  height: 1,
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () async {
                    final authController = Get.find<AuthController>();
                    await authController.signOut();
                    Get.offAll(() => const LoginScreen());
                  },
                  child: _item('assets/icons/ic_share.svg', 'Logout', iconData: Icons.logout),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(String sourceImage, String name, {IconData? iconData}) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.colorwhite, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: <Widget>[
          iconData != null
              ? Icon(iconData, size: 20.h, color: AppColors.lightPrimaryColor)
              : SvgPicture.asset(
                  sourceImage,
                  width: 20.h,
                ),
          SizedBox(
            width: 10.w,
          ),
          Text(name,
              style: CustomTextStyles.textBlack20
                  .copyWith(fontWeight: FontWeight.w100)),
          const Spacer(),
          const Icon(
            Icons.arrow_forward_ios,
            color: Color(0XFFBDBDBD),
            size: 16,
          ),
        ],
      ),
    );
  }

  Future<void> _shareApp() async {
    final PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String url = '';
    if (GetPlatform.isIOS) {
      url = 'https://apps.apple.com/app/id${AppConstants.appIdIOS}';
    } else {
      url =
          'https://play.google.com/store/apps/details?id=${packageInfo.packageName}';
    }
    await Share.share(url);
  }

  Future<void> openPrivacy() async {
    await launchUrl(Uri.parse(AppConstants.privacyUrl)).then((bool value) {});
  }
}
