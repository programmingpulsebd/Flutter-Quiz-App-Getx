import 'package:flutter_quiz_app_getx/utils/config/api_url.dart';
import 'package:http/http.dart' as http;

class CategoryServices {


  Future<http.Response> getCategories() async {
    try {
      final categoryUrl = Uri.parse(ApiUrl.categories);

      final response = await http.get(categoryUrl);

      return response;
    } catch (e) {
      throw Exception("Something went wrong : $e");
    }
  }
}
