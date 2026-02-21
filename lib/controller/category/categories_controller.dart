import 'dart:convert';
import 'package:flutter_quiz_app_getx/model/category/categories.dart';
import 'package:get/get.dart';
import '../../services/category/category_services.dart';

class CategoriesController extends GetxController {

  final CategoryServices categoryServices = CategoryServices();

  var categories = <Categories>[].obs;
  var isLoading = false.obs;
  var errorMessage = "".obs;

  Future<void> fetchCategories() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";
      categories.clear();

      final response = await categoryServices.getCategories();

      if (response.statusCode == 200) {

        final result = jsonDecode(response.body);

        if (result["success"] == true) {

          var data = result["categories"];

          for (var i = 0; i < data.length; i++) {
            categories.add(
              Categories.fromJson(data[i]),
            );
          }

        }

        else {
          errorMessage.value = "API returned false";
        }

      } else {
        errorMessage.value =
        "Server Error: ${response.statusCode}";
      }

    } catch (e) {
      errorMessage.value = "Exception: $e";
    } finally {
      isLoading.value = false;
    }
  }
}
