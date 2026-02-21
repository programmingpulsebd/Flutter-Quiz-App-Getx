import 'package:flutter_quiz_app_getx/utils/config/app_config.dart';

class ApiUrl {


  static final String _authBase ="${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/auth/";
  static final String signUpUrl = "${_authBase}signup.php";
  static final String loginUrl  = "${_authBase}login.php";
  static String profileUrl(String email) => "${_authBase}get_profile.php?email=$email";
  static final String updateProfileUrl = "${_authBase}update_profile.php";



  static final String rankBase ="${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/admin/";
  static final String ranking = "${rankBase}get_rank.php";


  static final String categories = "${rankBase}get_category.php";
  static final String question = "${rankBase}get_questions_by_category.php";
  static final String updateScore = "${rankBase}update_score.php";



  static final String logoutUrl = "";
}
