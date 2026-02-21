import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/controller/auth/auth_controller.dart';
import 'package:get/get.dart';
import '../../../common/widgets/app_text_field.dart';
import '../../../common/widgets/gradient_button.dart';
import '../../../common/widgets/logo_card.dart';
import '../../../utils/config/app_text.dart';
import '../../widgets/profile/glass_card.dart';

class ProfileUpdateScreen extends StatelessWidget {
  const ProfileUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.sizeOf(context);
    final c = Get.put(AuthController());

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (c.profile.value == null) {
        await c.loadProfile();
      }
      c.loadUserProfile();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      c.loadUserProfile();
    });
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("প্রোফাইল আপডেট"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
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
                LogoCard(size: size, title: AppText.profileUpdateHeader),
                const SizedBox(height: 22),
                const Text(
                  "আপনার প্রোফাইল আপডেট করুন",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "নাম পরিবর্তন করুন এবং চাইলে প্রোফাইল ছবি আপলোড করুন।",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 22),

                Form(
                  key: c.formKey,
                  child: GlassCard(
                    child: Column(
                      children: [


                        Obx(() {

                          final File? img = c.pickedImage.value;
                          final netUrl = c.profileImageUrl;
                          ImageProvider? provider;
                          if (img != null) {
                            provider = FileImage(img);
                          } else if (netUrl.isNotEmpty) provider = NetworkImage(netUrl);

                          return Column(
                            children: [
                            CircleAvatar(
                            radius: 54,
                            backgroundColor: Colors.white.withValues(alpha: 0.20),
                            backgroundImage: provider,
                            child: provider == null
                                ? const Icon(Icons.person, size: 46, color: Colors.white)
                                : null,
                          ),
                              const SizedBox(height: 12),

                              Row(
                                children: [
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: c.pickFromGallery,
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        side: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      child: const Text("গ্যালারি"),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: OutlinedButton(
                                      onPressed: c.pickFromCamera,
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        side: BorderSide(color: Colors.white.withValues(alpha: 0.25)),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                      ),
                                      child: const Text("ক্যামেরা"),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }),

                        const SizedBox(height: 16),

                        AppTextField(
                          label: "নাম",
                          hint: "আপনার নতুন নাম লিখুন",
                          prefixIcon: Icons.person,
                          controller: c.nameController,
                          textInputAction: TextInputAction.done,
                          validator: (v) {
                            final value = (v ?? "").trim();
                            if (value.isEmpty) return "নাম দিন";
                            if (value.length < 3) return "নাম কমপক্ষে ৩ অক্ষরের হতে হবে";
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        Obx(() => GradientButton(
                          text: c.isLoading.value ? "আপডেট হচ্ছে..." : "আপডেট করুন",
                          onPressed: c.isLoading.value ? null : c.updateProfile,
                        )),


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

