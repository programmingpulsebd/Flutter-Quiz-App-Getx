import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/search/category_model.dart';
import '../../services/search/search_service.dart';

class CategorySearchController extends GetxController {
  final SearchService _service = SearchService();

  final RxBool isLoading = false.obs;
  final RxString error = "".obs;

  final RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  final RxList<CategoryModel> filteredCategories = <CategoryModel>[].obs;

  final RxString searchText = "".obs;
  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadCategories();

    debounce<String>(
      searchText,
          (q) => _applyFilter(q),
      time: const Duration(milliseconds: 250),
    );
  }

  Future<void> loadCategories() async {
    try {
      isLoading.value = true;
      error.value = "";

      final data = await _service.fetchCategories();
      allCategories.assignAll(data);
      filteredCategories.assignAll(data);

      final q = searchText.value.trim();
      if (q.isNotEmpty) _applyFilter(q);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void onSearchChanged(String v) => searchText.value = v;

  void clearSearch() {
    searchController.clear();
    searchText.value = "";
    filteredCategories.assignAll(allCategories);
  }

  void _applyFilter(String q) {
    final query = q.trim().toLowerCase();
    if (query.isEmpty) {
      filteredCategories.assignAll(allCategories);
      return;
    }

    filteredCategories.assignAll(
      allCategories.where((c) {
        final name = (c.name ?? "").toLowerCase();
        return name.contains(query);
      }).toList(),
    );
  }

  String imageUrl(String path) => _service.imageUrl(path);

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
