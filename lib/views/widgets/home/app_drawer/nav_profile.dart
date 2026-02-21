import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import '../../../../utils/helper/date_helper.dart';
import '../../../../utils/themes/app_colors.dart';

class NavProfile extends StatelessWidget {
  const NavProfile({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.email,
    required this.score,
  });

  final String imageUrl;
  final String name;
  final String email;
  final int score;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.primaryColor.withValues(alpha: 0.18)),
          ),
          child: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white.withValues(alpha: 0.25),
            backgroundImage: NetworkImage(imageUrl),

          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                email.isEmpty ? "সাইন ইন করা নেই" : email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.72),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.emoji_events_rounded,
                        color: Colors.amber, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      "${DateHelper.toBanglaNumber(score.toString())} পয়েন্ট",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        IconButton(
          tooltip: "বন্ধ করুন",
          onPressed: () =>
          {

            Get.back()
          },
          icon: Icon(Icons.close_rounded, color: Colors.white.withValues(alpha: 0.9)),
        ),
      ],
    );
  }
}
