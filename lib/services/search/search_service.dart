import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../model/search/category_model.dart';
import '../../utils/config/api_url.dart';
import '../../utils/config/app_config.dart';

class SearchService {


  Future<List<CategoryModel>> fetchCategories() async {
    final uri = Uri.parse(ApiUrl.categories);

    final res = await http.get(
      uri,
      headers: const {"Accept": "application/json"},
    );

    if (res.statusCode != 200) {
      throw Exception("API Error: ${res.statusCode}");
    }

    final decoded = jsonDecode(res.body);

    if (decoded is! Map<String, dynamic>) {
      throw Exception("Invalid JSON format (expected object)");
    }

    if (decoded["success"] != true) {
      throw Exception(decoded["message"]?.toString() ?? "Request failed");
    }

    final raw = decoded["categories"];
    if (raw is! List) {
      throw Exception("Invalid JSON: 'categories' is not a List");
    }

    return raw
        .map((e) => CategoryModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  /// ✅ image full url (admin folder compatible)
  String imageUrl(String path) {
    final clean = path.trim();
    if (clean.isEmpty || clean.toLowerCase() == "null") return "";

    if (clean.startsWith("http")) return clean;

    final base = AppConfig.baseUrl; // https://domain.com/
    final fixedBase = base.endsWith("/") ? base : "$base/";

    // তোমার server path: quiz_admin_app/quiz_admin_app/admin/
    const prefix = "quiz_admin_app/quiz_admin_app/admin/";
    final fixedPath = clean.startsWith("/") ? clean.substring(1) : clean;

    return "$fixedBase$prefix$fixedPath";
  }
}
