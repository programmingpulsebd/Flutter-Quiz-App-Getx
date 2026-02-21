import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/controller/auth/auth_controller.dart';
import 'package:flutter_quiz_app_getx/utils/config/app_config.dart';
import 'package:get/get.dart';
import 'package:flutter_quiz_app_getx/controller/category/categories_controller.dart';
import '../../../widgets/home/app_drawer/app_drawer.dart';
import '../../../widgets/home/custom_appbar/app_bar_widgets.dart';
import '../../../widgets/home/home_widget/main_item.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final String baseUrl =
      "${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/admin/";

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.put(AuthController());
    final CategoriesController catController = Get.put(CategoriesController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (catController.categories.isEmpty && !catController.isLoading.value) {
        catController.fetchCategories();
      }
    });

    return Scaffold(
      drawer: const AppDrawer(),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: false,
        scrolledUnderElevation: 0,
        title: const Text(AppConfig.appName),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [AppBarWidget(controller: controller)],
      ),

      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0B1220),
                  Color(0xFF0E2A47),
                ],
              ),
            ),
          ),

          MainItem(catController: catController, baseUrl: baseUrl),
        ],
      ),
    );
  }
}
