import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../common/widgets/app_text_field.dart';
import '../../../common/widgets/gradient_button.dart';
import '../../../controller/auth/auth_controller.dart';
import '../../../routes/app_routes.dart';

class SignupForm extends StatelessWidget {
  const SignupForm({super.key});

  @override
  Widget build(BuildContext context) {

    final AuthController authController = Get.put(AuthController(), permanent: true);

    return Form(
      key: authController.signupFormKey,
      child: Container(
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
        child: Column(
          children: [
            AppTextField(
              label: "নাম",
              hint: "আপনার পূর্ণ নাম লিখুন",
              prefixIcon: Icons.person_rounded,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              controller: authController.nameController,
              validator: (v) {
                final value = (v ?? "").trim();
                if (value.isEmpty) return "নাম দিন";
                if (value.length < 3) return "নাম কমপক্ষে ৩ অক্ষরের হতে হবে";
                return null;
              },
            ),
            const SizedBox(height: 14),

            AppTextField(
              label: "ইমেইল",
              hint: "example@gmail.com",
              prefixIcon: Icons.email_rounded,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              controller: authController.emailController,
              validator: (v) {
                final value = (v ?? "").trim();
                if (value.isEmpty) return "ইমেইল দিন";
                if (!GetUtils.isEmail(value)) return "সঠিক ইমেইল দিন";
                return null;
              },
            ),
            const SizedBox(height: 14),

            AppTextField(
              label: "পাসওয়ার্ড",
              hint: "********",
              prefixIcon: Icons.lock_rounded,
              isPassword: true,
              textInputAction: TextInputAction.next,
              controller: authController.passwordController,
              validator: (v) {
                final value = (v ?? "");
                if (value.isEmpty) return "পাসওয়ার্ড দিন";
                if (value.length < 6) return "কমপক্ষে ৬ অক্ষরের পাসওয়ার্ড দিন";
                return null;
              },
            ),
            const SizedBox(height: 14),

            // ✅ confirm password uses separate controller
            AppTextField(
              label: "পাসওয়ার্ড নিশ্চিত করুন",
              hint: "********",
              prefixIcon: Icons.lock_outline_rounded,
              isPassword: true,
              textInputAction: TextInputAction.done,
              controller: authController.confirmPasswordController,
              validator: (v) {
                final value = (v ?? "");
                if (value.isEmpty) return "পাসওয়ার্ড নিশ্চিত করুন";
                if (value != authController.passwordController.text) {
                  return "দুইটি পাসওয়ার্ড এক নয়";
                }
                return null;
              },
            ),

            const SizedBox(height: 18),

            Obx(() {
              return GradientButton(
                text: authController.isLoading.value ? "সাইনআপ হচ্ছে..." : "সাইনআপ করুন",
                onPressed: authController.isLoading.value
                    ? null
                    : () => authController.signUp(),

              );


            }),

            const SizedBox(height: 14),

            Text.rich(
              TextSpan(
                text: "আগে থেকেই অ্যাকাউন্ট আছে? ",
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text: "লগইন করুন",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.offAndToNamed(AppRoutes.login);
                      },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
