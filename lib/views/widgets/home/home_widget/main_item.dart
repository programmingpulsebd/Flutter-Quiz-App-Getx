import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/home_widget/search.dart';
import 'package:flutter_quiz_app_getx/views/widgets/home/home_widget/welcome.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../controller/category/categories_controller.dart';
import '../../../../routes/app_routes.dart';
import '../../../shimmer/home_shimmer.dart';
import '../home_widget/glass_card.dart';
import '../home_widget/category_card.dart';
import 'home_tile.dart';
import 'last_item.dart';

class MainItem extends StatelessWidget {
  const MainItem({
    super.key,
    required this.catController,
    required this.baseUrl,
  });

  final CategoriesController catController;
  final String baseUrl;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        if (catController.isLoading.value && catController.categories.isEmpty) {
          return const HomeScreenShimmer();
        }

        return RefreshIndicator(
          onRefresh: () async => catController.fetchCategories(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WelcomeHeader(),

                const SizedBox(height: 14),

                CustomSearchBar(
                  hint: "ক্যাটাগরি খুঁজুন...",
                  onTap: () {
                    Get.toNamed(AppRoutes.search);
                  },
                ),

                const SizedBox(height: 18),

                HomeTile(catController: catController),

                const SizedBox(height: 12),

                if (catController.errorMessage.value.isNotEmpty)
                  GlassCard(
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            catController.errorMessage.value,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        TextButton(
                          onPressed: () => catController.fetchCategories(),
                          child: const Text("Retry"),
                        ),
                      ],
                    ),
                  )
                else if (catController.categories.isEmpty)
                  GlassCard(
                    child: Text(
                      "কোন ক্যাটাগরি পাওয়া যায়নি",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: catController.categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.95,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemBuilder: (context, index) {
                      final c = catController.categories[index];

                      final imgPath = c.image ?? "";
                      final imgUrl = imgPath.startsWith("http")
                          ? imgPath
                          : "$baseUrl$imgPath";

                      return CategoryCard(
                        title: c.name ?? "",
                        imageUrl: imgUrl,
                        onTap: () {
                          Get.toNamed(AppRoutes.quiz, arguments: c.id);
                        },
                      );
                    },
                  ),

                const SizedBox(height: 18),

                LastItem(),
              ],
            ),
          ),
        );
      }),
    );
  }
}
