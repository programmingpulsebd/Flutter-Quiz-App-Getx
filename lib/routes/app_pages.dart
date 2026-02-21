import 'package:flutter_quiz_app_getx/routes/app_routes.dart';
import 'package:flutter_quiz_app_getx/views/screen/auth/profile_update_screen.dart';
import 'package:flutter_quiz_app_getx/views/screen/main/rank/ranking_screen.dart';
import 'package:flutter_quiz_app_getx/views/screen/main/search/search_screen.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../controller/search/search_controller.dart';
import '../views/screen/auth/login_screen.dart';
import '../views/screen/auth/signup_screen.dart';
import '../views/screen/main/bottom/bottom_nav_screen.dart';
import '../views/screen/main/home/home_screen.dart';
import '../views/screen/auth/profile_screen.dart';
import '../views/screen/main/quiz/quiz_result_screen.dart';
import '../views/screen/main/quiz/quiz_screen.dart';
import '../views/screen/main/splash/splash_screen.dart';
import '../views/widgets/setting/app_info_screen.dart';
import '../views/widgets/setting/privacy_policy_screen.dart';
import '../views/widgets/setting/support_screen.dart';
import '../views/widgets/setting/terms_condition_screen.dart';

class AppPages {

  static const initial = AppRoutes.splash;

  static final routes = [

    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.bottomNav, page: () =>  BottomNavScreen()),


    GetPage(name: AppRoutes.register, page: () => const SignupScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
      GetPage(name: AppRoutes.profile, page: () => const ProfileScreen()),
    GetPage(name: AppRoutes.profileUpdate, page: () => const ProfileUpdateScreen()),


    GetPage(name: AppRoutes.home, page: () =>  HomeScreen()),
    GetPage(name: AppRoutes.ranking, page: () => const RankingScreen()),
    GetPage(name: AppRoutes.quiz, page: () => const QuizScreen()),
    GetPage(name: AppRoutes.quizResult, page: () => const QuizResultScreen()),





    GetPage(name: AppRoutes.privacyPolicy, page: () => const PrivacyPolicyScreen()),

    GetPage(
      name: AppRoutes.support,
      page: () => const SupportScreen(),
    ),

    GetPage(
      name: AppRoutes.teramCondition,
      page: () => const TermsConditionScreen(),
    ),

    GetPage(
      name: AppRoutes.appInfo,
      page: () => const AppInfoScreen(),
    ),


    // app_pages.dart
    GetPage(
      name: AppRoutes.search,
      page: () => const SearchScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut(() => CategorySearchController());
      }),
    ),



  ];



}