import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/services/auth/session_service.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/setting_tile.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/glass_card.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../routes/app_routes.dart';

class LogOutInfo extends StatelessWidget {
  const LogOutInfo({
    super.key,
    required this.service,
  });

  final SessionService service;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          SettingTile(
            icon: Icons.logout,
            title: "লগ আউট",
            subtitle: "অ্যাকাউন্ট থেকে বের হয়ে যান",
            isDanger: true,
            onTap: () async {
              service.clearSession();
              Get.offAndToNamed(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}

