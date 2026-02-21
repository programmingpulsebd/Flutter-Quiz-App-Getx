import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/mini_stat.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/primary_button.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/glass_card.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:iconsax/iconsax.dart';
import '../../../model/profile/profile_model.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/helper/date_helper.dart';
import 'avatar_header.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.p,
    required this.hasImage,
    required this.imageUrl,
  });

  final ProfileModel? p;
  final bool hasImage;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          AvatarHeader(
            name: p!.name,
            email: p!.email,
            hasImage: hasImage,
            imageUrl: imageUrl,
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: MiniStat(
                  icon: Iconsax.cup,
                  title: "স্কোর",
                  value: DateHelper.toBanglaNumber(
                    p!.score.toString(),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniStat(
                  icon: Iconsax.bank,
                  title: "র‌্যাংকিং",
                  value:
                  "${DateHelper.toBanglaNumber(p!.score.toString())} পয়েন্ট",
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          PrimaryButton(
            text: "প্রোফাইল আপডেট করুন",
            icon: Iconsax.edit,
            onPressed: () {
              Get.toNamed(AppRoutes.profileUpdate);
            },
          ),
        ],
      ),
    );
  }
}
