import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/app_drawer/glass_card.dart';
import 'package:get/get.dart';
import '../../../../controller/auth/auth_controller.dart';
import '../../../../utils/config/app_config.dart';
import 'nav_item_list.dart';
import 'nav_profile.dart';
import 'nav_row_item.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {

    final auth = Get.find<AuthController>();

    return Drawer(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0B1220),
              Color(0xFF0E2A47),
              Color(0xFF1B6A6A),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 12),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: GlassCard(
                  child: Obx(() {
                    final p = auth.profile.value;

                    final name = (p?.name ?? "অতিথি").toString();
                    final email = (p?.email ?? "").toString();
                    final score = p?.score ?? 0;

                    final img = p?.profileImage;
                    final imageUrl =
                        "${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/auth/$img";

                    return NavProfile(imageUrl: imageUrl, name: name, email: email, score: score);
                  }),
                ),
              ),

              const SizedBox(height: 12),

              NavRowItem(),

              const SizedBox(height: 12),

              NavItemList(),




            ],
          ),
        ),
      ),
    );
  }
}



