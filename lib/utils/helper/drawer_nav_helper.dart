import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';

import '../../routes/app_routes.dart';
import '../../services/auth/session_service.dart';

class DrawerNavHelper {
  DrawerNavHelper._();

  static Future<void> rateApp() async {
    final Uri url = Uri.parse("https://play.google.com/store/apps/details?id=com.example.flutter_quiz_app_getx");

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch store';
      }
    } catch (e) {
      Get.snackbar("Error", "Could not open Play Store", snackPosition: SnackPosition.BOTTOM);
    }
  }

  /// Share App - Fixed with share_plus best practices
  static void shareApp(BuildContext context) {
    final String text = "share_app_text".tr;

    // Safety check: MethodChannel fails if text is empty or just whitespace
    if (text.trim().isEmpty) {
      print("Error: Share text is empty. Check your translation keys.");
      return;
    }

    // share_plus requires a 'sharePositionOrigin' for iPads to avoid crashing
    final box = context.findRenderObject() as RenderBox?;

    Share.share(
      text,
      subject: 'Check out this app!', // Useful for email sharing
      sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
    );
  }

  /// Navigation Utility
  static void goTo(String routeName) {
    Get.back(); // Close drawer first
    Get.toNamed(routeName);
  }

  /// Logout Utility
  static void logout() {
    Get.back(); // Close drawer
    Get.defaultDialog(
      title: "Logout",
      middleText: "Are you sure you want to exit?",
      onConfirm: () {
        // Clear your session logic here
        // SessionService.to.logout();
        Get.offAllNamed(AppRoutes.login);
      },
      textConfirm: "Yes",
      textCancel: "No",
    );
  }
}