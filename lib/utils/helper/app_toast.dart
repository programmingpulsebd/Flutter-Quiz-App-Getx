import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:motion_toast/motion_toast.dart';

class AppToast {
  AppToast._();

  static BuildContext? get _context => Get.overlayContext;

  static void _show({
    required IconData icon,
    required Color primaryColor,
    required Color secondaryColor,
    required String message,
    required String title,
  }) {
    final context = _context;
    if (context == null) return;

    MotionToast(
      icon: icon,
      primaryColor: primaryColor,
      secondaryColor: secondaryColor,
      borderRadius: 20,
      width: 350,
      height: 90,
      dismissable: true,
      toastDuration: const Duration(seconds: 3),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      description: Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 16,
        ),
      ),
    ).show(context);
  }

  /// ✅ সফল
  static void success({required String message}) {
    _show(
      icon: Icons.check_circle,
      primaryColor: Colors.green.shade600,
      secondaryColor: Colors.greenAccent,
      message: message,
      title: "সফল 🎉",
    );
  }

  /// ❌ ত্রুটি
  static void error({required String message}) {
    _show(
      icon: Icons.error,
      primaryColor: Colors.red.shade600,
      secondaryColor: Colors.redAccent,
      message: message,
      title: "ত্রুটি",
    );
  }

  /// ⚠ সতর্কবার্তা
  static void warning({required String message}) {
    _show(
      icon: Icons.warning,
      primaryColor: Colors.orange.shade700,
      secondaryColor: Colors.orangeAccent,
      message: message,
      title: "সতর্কবার্তা",
    );
  }

  /// ℹ তথ্য
  static void info({required String message}) {
    _show(
      icon: Icons.info,
      primaryColor: Colors.blue.shade600,
      secondaryColor: Colors.lightBlueAccent,
      message: message,
      title: "তথ্য",
    );
  }
}