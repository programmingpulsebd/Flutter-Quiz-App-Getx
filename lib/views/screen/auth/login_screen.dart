import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/utils/config/app_text.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

import '../../../common/widgets/app_text_field.dart';
import '../../../common/widgets/gradient_button.dart';
import '../../../common/widgets/logo_card.dart';
import '../../../controller/auth/auth_controller.dart';
import '../../../routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    final AuthController authController = Get.put(AuthController() );


    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0B1220),
              Color(0xFF0E2A47),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            child: Column(
              children: [
                const SizedBox(height: 12),

                LogoCard(size: size, title: AppText.signupHeader,),

                const SizedBox(height: 22),

                const Text(
                  "লগইন করুন",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "আপনার অ্যাকাউন্টে প্রবেশ করতে তথ্য দিন",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.35,
                  ),
                ),

                const SizedBox(height: 22),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.18),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.28),
                        blurRadius: 28,
                        offset: const Offset(0, 18),
                      ),
                    ],
                  ),
                  child: Form(
                    key: authController.loginFormKey,
                    child: Column(
                      children: [


                        AppTextField(
                          controller: authController.emailController,
                          label: "ইমেইল",
                          hint: "example@gmail.com",
                          prefixIcon: Icons.email_rounded,
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) {
                            final value = (v ?? "").trim();
                            if (value.isEmpty) return "ইমেইল দিন";
                            if (!value.contains("@") || !value.contains(".")) {
                              return "সঠিক ইমেইল দিন";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        AppTextField(
                          controller: authController.passwordController,
                          label: "পাসওয়ার্ড",
                          hint: "********",
                          prefixIcon: Icons.lock_rounded,
                          isPassword: true,
                          textInputAction: TextInputAction.next,
                          validator: (v) {
                            final value = (v ?? "");
                            if (value.isEmpty) return "পাসওয়ার্ড দিন";
                            if (value.length < 6) {
                              return "কমপক্ষে ৬ অক্ষরের পাসওয়ার্ড দিন";
                            }
                            return null;
                          },
                        ),



                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              // TODO: Forgot password action
                            },
                            child: Text(
                              "পাসওয়ার্ড ভুলে গেছেন?",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.95),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                    Obx((){
                      return     GradientButton(
                        text: authController.isLoading.value ? "লগইন হচ্ছে..." : "লগইন করুন",
                        onPressed:authController.isLoading.value ? null : () => authController.logIn(),
                      );
                    }),

                        const SizedBox(height: 14),

                        Text.rich(
                          TextSpan(
                            text: "অ্যাকাউন্ট নেই? ",
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                            children: [
                              TextSpan(
                                text: "সাইন আপ করুন",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.offAndToNamed(AppRoutes.register);
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),








              ],
            ),
          ),
        ),
      ),
    );
  }
}





