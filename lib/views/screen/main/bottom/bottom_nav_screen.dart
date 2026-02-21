import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quiz_app_getx/views/screen/auth/profile_screen.dart';
import 'package:flutter_quiz_app_getx/views/screen/main/rank/ranking_screen.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../controller/bottom_nav/bottom_controller.dart';
import '../home/home_screen.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final BottomController bottomController = Get.put(BottomController());

  final List<Widget> screens = [
    HomeScreen(),
    RankingScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        systemNavigationBarColor: Color(0xFF0E2A47),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );

    return WillPopScope(
      onWillPop: () => onBackPressed(context),
      child: Scaffold(
        extendBody: true,
        body: Obx(() => screens[bottomController.selectedIndex.value]),

        bottomNavigationBar: Obx(() {
          return BottomNavigationBar(
            currentIndex: bottomController.selectedIndex.value,
            onTap: (index) {
              bottomController.selectedIndex.value = index;
            },
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey,
            backgroundColor: const Color(0xFF0E2A47),
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Iconsax.home),
                label: "হোম",
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.ranking),
                label: "র‍্যাঙ্কিং",
              ),
              BottomNavigationBarItem(
                icon: Icon(Iconsax.user),
                label: "প্রোফাইল",
              ),
            ],
          );
        }),
      ),
    );
  }

  Future<bool> onBackPressed(BuildContext context) async {


    if (bottomController.selectedIndex.value != 0) {
      bottomController.selectedIndex.value = 0;
      return false;
    }

    bool exit = false;

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Color(0xFF0E2A47),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text("অ্যাপ থেকে বের হতে চান?",  style: TextStyle(color: Colors.white)),
          content: const Text("আপনি কি নিশ্চিত যে অ্যাপটি বন্ধ করতে চান?",  style: TextStyle(color: Colors.white)),
          actions: [
            TextButton(
              onPressed: () {
                exit = false;
                Navigator.pop(context);
              },
              child: const Text("বাতিল",  style: TextStyle(color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                exit = true;
                Navigator.pop(context);
              },
              child: const Text(
                "বের হোন",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (exit) {
      SystemNavigator.pop();
    }

    return false;
  }
}