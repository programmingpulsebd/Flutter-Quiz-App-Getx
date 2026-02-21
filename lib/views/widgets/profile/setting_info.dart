import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/setting_tile.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/divider_line.dart';
import 'package:motion_toast/motion_toast.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/helper/app_toast.dart';
import 'glass_card.dart';

class SettingInfo extends StatelessWidget {
  const SettingInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [

          SettingTile(
            icon: Icons.lock_outline,
            title: "পাসওয়ার্ড পরিবর্তন",
            subtitle: "নতুন পাসওয়ার্ড সেট করুন",
            onTap: () {
              // Get.toNamed(AppRoutes.changePassword);
            },
          ),




          const DividerLine(),



          SettingTile(
            icon: Icons.privacy_tip_outlined,
            title: "প্রাইভেসি পলিসি",
            subtitle: "আমাদের নীতিমালা দেখুন",
            onTap: () {
              Get.toNamed(AppRoutes.privacyPolicy);

            },
          ),

          const DividerLine(),

          SettingTile(
            icon: Icons.description_outlined,
            title: "টার্মস & কন্ডিশন",
            subtitle: "ব্যবহারের শর্তাবলী",
            onTap: () {

              Get.toNamed(AppRoutes.teramCondition);



            },


          ),

          const DividerLine(),

          SettingTile(
            icon: Icons.star_border,
            title: "অ্যাপ রেটিং দিন",
            subtitle: "আমাদের ৫⭐ রেটিং দিন",
            onTap: () {

              AppToast.info( message: "লগইন সফল হয়েছে 🎉");

            },
          ),

          const DividerLine(),

          SettingTile(
            icon: Icons.share_outlined,
            title: "অ্যাপ শেয়ার করুন",
            subtitle: "বন্ধুদের সাথে শেয়ার করুন",
            onTap: () {

            },
          ),

          const DividerLine(),

          // 💬 Support
          SettingTile(
            icon: Icons.support_agent_outlined,
            title: "সাপোর্ট",
            subtitle: "যোগাযোগ করুন",
            onTap: () {
              Get.toNamed(AppRoutes.support);
            },
          ),

          const DividerLine(),



          SettingTile(
            icon: Icons.info_outline,
            title: "অ্যাপ সম্পর্কে",
            subtitle: "ভার্সন 1.0.0",
            onTap: () {

              Get.toNamed(AppRoutes.appInfo);

            },
          ),





        ],
      ),
    );
  }
}
