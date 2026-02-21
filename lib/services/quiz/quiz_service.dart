import 'package:http/http.dart' as http;
import 'package:flutter_quiz_app_getx/utils/config/api_url.dart';

class QuizService {


  Future<http.Response> fetchQuestions(int categoryId) async {
    final url = Uri.parse("${ApiUrl.question}?category_id=$categoryId");
    return await http.get(url);
  }



  Future<http.Response> addScore({
    required String email,
    required int addScore,
  }) async {
    final url = Uri.parse(ApiUrl.updateScore);
    return await http.post(url, body: {
      "email": email,
      "add_score": addScore.toString(),
    });
  }







}
