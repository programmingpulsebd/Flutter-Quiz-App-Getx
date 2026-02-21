import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/search/search_controller.dart';
import '../../../../routes/app_routes.dart';
import '../../../shimmer/search_grid_shimmer.dart';
import '../../../widgets/search/category_card.dart';
import '../../../widgets/search/error_view.dart';
import '../../../widgets/search/no_result_view.dart';

class SearchScreen extends GetView<CategorySearchController> {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {

    Get.put(CategorySearchController(), permanent: false);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,

        title: const Text(
          "সকল ক্যাটাগরি",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1220), Color(0xFF0E2A47), Color(0xFF1B6A6A)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 6),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: SearchWidget(controller: controller),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Obx(() {
                      final count = controller.filteredCategories.length;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "রেজাল্ট: $count টি ক্যাটাগরি",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (controller.isLoading.value)
                              const SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white70,
                                ),
                              ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value &&
                      controller.filteredCategories.isEmpty) {
                    return const SearchGridShimmer();
                  }

                  if (controller.error.value.isNotEmpty) {
                    return ErrorView(
                      message: controller.error.value,
                      onRetry: controller.loadCategories,
                    );
                  }

                  final list = controller.filteredCategories;

                  if (list.isEmpty) {
                    return NoResultView();
                  }

                  return RefreshIndicator(
                    onRefresh: controller.loadCategories,
                    color: const Color(0xFF1B6A6A),
                    child: GridView.builder(
                      padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.95,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                      ),
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final item = list[i];
                        return CategoryCard(
                          title: (item.name ?? "Unnamed").trim(),
                          icon: Icons.category_rounded,
                          onTap: () {
                            Get.toNamed(AppRoutes.quiz, arguments: item.id);

                          },
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchWidget extends StatelessWidget {
  const SearchWidget({
    super.key,
    required this.controller,
  });

  final CategorySearchController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller.searchController,
      onChanged: controller.onSearchChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        fillColor: Colors.white.withValues(alpha: 0.14),
        filled: true,
        prefixIcon: const Icon(Icons.search),
        prefixIconColor: Colors.white,
        hintText: "ক্যাটাগরি খুঁজুন...",
        hintStyle: const TextStyle(color: Colors.white),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.18),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.18),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.white,
            width: 1.2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.red.withOpacity(0.85),
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Colors.red.withOpacity(0.95),
            width: 1.2,
          ),
        ),
      ),
    );
  }
}





