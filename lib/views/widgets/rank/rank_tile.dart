import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/config/app_config.dart';
import '../../../../utils/helper/date_helper.dart';

class RankTile extends StatelessWidget {
  const RankTile({super.key,
    required this.user,
    required this.badge,
    this.isMe = false,
  });

  final dynamic user;
  final String badge;
  final bool isMe;

  String _safeImageName(dynamic user) {
    final v = (user?.image ??
        user?.profileImage ??
        user?['image'] ??
        user?['profileImage'] ??
        user?['profile_image'] ??
        user?.profile_image ??
        "")
        .toString()
        .trim();

    if (v.isEmpty) return "";
    if (v.toLowerCase() == "null") return "";
    return v;
  }

  String _buildProfileUrl(String img) {
    return "${AppConfig.baseUrl}quiz_admin_app/quiz_admin_app/auth/$img";
  }

  @override
  Widget build(BuildContext context) {
    final img = _safeImageName(user);
    final hasImage = img.isNotEmpty;
    final imageUrl = hasImage ? _buildProfileUrl(img) : "";

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(isMe ? 0.18 : 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              DateHelper.toBanglaNumber(user.rank.toString()),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withOpacity(0.95),
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 8),

          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white12,
            child: ClipOval(
              child: hasImage
                  ? Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white24,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Iconsax.user, color: Colors.white, size: 20),
              )
                  : const Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name.toString(),
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.95),
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  "${DateHelper.toBanglaNumber(user.score.toString())} পয়েন্ট",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.72),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),
          Text(badge, style: const TextStyle(fontSize: 18)),

        ],
      ),
    );
  }
}