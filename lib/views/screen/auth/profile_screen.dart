import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/services/auth/session_service.dart';
import 'package:get/get.dart';
import '../../../controller/auth/auth_controller.dart';
import '../../../utils/config/app_config.dart';
import '../../shimmer/profile_shimmer.dart';
import '../../widgets/profile/account_info.dart';
import '../../widgets/profile/error_view.dart';
import '../../widgets/profile/logout_info.dart';
import '../../widgets/profile/profile_header.dart';
import '../../widgets/profile/section_tile.dart';
import '../../widgets/profile/setting_info.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.put(AuthController());
    final SessionService service = SessionService();

    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: const Text("প্রোফাইল"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: controller.loadProfile,
            icon: const Icon(Icons.refresh),
            tooltip: "রিফ্রেশ",
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient:  LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B1220), Color(0xFF0E2A47)],
          ),
        ),
        child: SafeArea(
          child: Obx(() {
            if (controller.isLoading.value) {
              return ProfileShimmer();
            }

            if (controller.errorMessage.value.isNotEmpty) {
              return ErrorView(
                message: controller.errorMessage.value,
                onRetry: controller.loadProfile,
              );
            }

            final p = controller.profile.value;
            if (p == null) {
              return ErrorView(
                message: "কোনো তথ্য পাওয়া যায়নি",
                onRetry: controller.loadProfile,
              );
            }

            final img = p.profileImage.trim();
            final hasImage = img.isNotEmpty && img.toLowerCase() != "null";
            final imageUrl =
                "${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/auth/$img";

            return RefreshIndicator(
              onRefresh: () async => controller.loadProfile(),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: [
                  ProfileHeader(p: p, hasImage: hasImage, imageUrl: imageUrl),

                  const SizedBox(height: 14),

                  AccountInfo(p: p),

                  const SizedBox(height: 16),

                  SectionTitle(title: "সেটিংস"),
                  const SizedBox(height: 10),

                  SettingInfo(),

                  const SizedBox(height: 16),

                  SectionTitle(title: "অ্যাকাউন্ট"),
                  const SizedBox(height: 10),

                  LogOutInfo(service: service),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
