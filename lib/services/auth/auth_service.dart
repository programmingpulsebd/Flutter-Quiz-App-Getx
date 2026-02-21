import 'package:flutter_quiz_app_getx/utils/config/api_url.dart';
import 'package:http/http.dart' as http;

class AuthService {


  Future<http.Response> signUp(Map<String, String> data) async {
    final signupUrl = Uri.parse(ApiUrl.signUpUrl);

    try {
      final response = await http
          .post(
        signupUrl,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: data,
      );


      return response;
    } catch (e) {
      throw Exception("Signup request failed: $e");
    }
  }


  Future<http.Response> logIn(Map<String, String> data) async {
    final loginUrl = Uri.parse(ApiUrl.loginUrl);

    try {
      final response = await http
          .post(
        loginUrl,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: data,
      );


      return response;
    } catch (e) {
      throw Exception("Signup request failed: $e");
    }
  }


  Future<http.Response> fetchProfile(String email) async {
    final url = Uri.parse(ApiUrl.profileUrl(email));

    try {
      final res = await http.get(url).timeout(const Duration(seconds: 15));
      return res;
    } catch (e) {
      throw Exception("Profile request failed: $e");
    }
  }

  Future<http.Response> updateProfile({
    required String name,
    required String email,
    String? profileImageBase64, // optional
  }) async {
    final url = Uri.parse(ApiUrl.updateProfileUrl);

    final body = <String, String>{
      "name": name,
      "email": email,
    };

    if (profileImageBase64 != null && profileImageBase64.isNotEmpty) {
      body["profile_image"] = profileImageBase64;
    }

    return await http.post(
      url,
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
      },
      body: body,
    );
  }



}
