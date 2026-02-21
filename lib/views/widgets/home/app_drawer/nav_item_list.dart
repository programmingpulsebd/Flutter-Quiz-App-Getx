import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/app_drawer/glass_card.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/app_drawer/section_lavel.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../../routes/app_routes.dart';
import '../../../../services/auth/session_service.dart';
import 'darwer_tile.dart';
import 'divider_line.dart';

class NavItemList extends StatelessWidget {
  const NavItemList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: GlassCard(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerTile(
                icon: Icons.home_rounded,
                title: "হোম",
                subtitle: "ক্যাটাগরি ও কুইজ",
                onTap: () => Get.back(),
              ),
              const DividerLine(),

              DrawerTile(
                icon: Icons.emoji_events_rounded,
                title: "র‍্যাঙ্কিং",
                subtitle: "টপ স্কোর দেখুন",
                onTap: () => Get.toNamed(AppRoutes.ranking),
              ),
              const DividerLine(),


              DrawerTile(
                icon: Icons.settings_rounded,
                title: "সেটিংস",
                subtitle: "থিম, ভাষা, অ্যাকাউন্ট",
                onTap: () => Get.toNamed(AppRoutes.profile),
              ),

              const SizedBox(height: 6),
              SectionLabel("আরও"),
              const SizedBox(height: 6),

              DrawerTile(
                icon: Icons.privacy_tip_outlined,
                title: "প্রাইভেসি পলিসি",
                subtitle: "নিয়মাবলী",
                onTap: ()  {
                  Get.toNamed(AppRoutes.privacyPolicy);
                },
              ),
              const DividerLine(),




              DrawerTile(
                icon: Icons.support_agent_rounded,
                title: "সাপোর্ট",
                subtitle: "হেল্প / যোগাযোগ",
                onTap: () => Get.toNamed(AppRoutes.support),
              ),


              const SizedBox(height: 10),

              DrawerTile(
                icon: Icons.logout_rounded,
                title: "লগ আউট",
                subtitle: "সেশন ক্লিয়ার করে বের হন",
                danger: true,
                onTap: () {
                  final SessionService service = SessionService();
                  service.clearSession();
                  Get.offAndToNamed(AppRoutes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
