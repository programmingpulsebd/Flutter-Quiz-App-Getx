import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/app_drawer/quick_action.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../../routes/app_routes.dart';

class NavRowItem extends StatelessWidget {
  const NavRowItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Expanded(
            child: QuickAction(
              icon: Icons.person_outline_rounded,
              label: "প্রোফাইল",
              onTap: () => Get.toNamed(AppRoutes.profile),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: QuickAction(
              icon: Icons.search_rounded,
              label: "সার্চ",
              onTap: () => Get.toNamed(AppRoutes.search),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: QuickAction(
              icon: Icons.emoji_events_outlined,
              label: "র‍্যাঙ্কিং",
              onTap: () => Get.toNamed(AppRoutes.ranking),
            ),
          ),
        ],
      ),
    );
  }
}
