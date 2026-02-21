import 'package:flutter_quiz_app_getx/utils/config/api_url.dart';
import 'package:http/http.dart' as http;

class RankingService {
  Future<http.Response> fetchRanking() async {
    final url = Uri.parse(ApiUrl.ranking);
    return await http.get(url);
  }
}
