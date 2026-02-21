import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/auth/signup_from.dart';
import '../../../common/widgets/logo_card.dart';
import '../../../utils/config/app_text.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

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
              Color(0xFF1B6A6A),

            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
            child: Column(
              children: [
                const SizedBox(height: 12),

                LogoCard(size: size, title: AppText.signupHeader),

                const SizedBox(height: 22),

                const Text(
                  AppText.signupHeader2,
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
                  AppText.signupHeader3,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.85),
                    height: 1.35,
                  ),
                ),

                const SizedBox(height: 22),

                SignupForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
