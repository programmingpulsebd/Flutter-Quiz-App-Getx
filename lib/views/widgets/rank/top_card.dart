import 'package:flutter/material.dart';

import '../../../../utils/config/app_config.dart';
import '../../../../utils/helper/date_helper.dart';

class TopCard extends StatelessWidget {
  const TopCard({
    required this.user,
    required this.badge,
    required this.highlight,
  });

  final dynamic user;
  final String badge;
  final bool highlight;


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
    if (user == null) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.10),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withOpacity(0.16)),
        ),
        child: const SizedBox(height: 90),
      );
    }

    final img = _safeImageName(user);
    final hasImage = img.isNotEmpty;
    final imageUrl = hasImage ? _buildProfileUrl(img) : "";

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(highlight ? 0.18 : 0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
        boxShadow: highlight
            ? [
          BoxShadow(
            color: Colors.black.withOpacity(0.22),
            blurRadius: 22,
            offset: const Offset(0, 12),
          )
        ]
            : null,
      ),
      child: Column(
        children: [
          Text(badge, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),

          // প্রোফাইল ইমেজ
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: highlight ? Colors.amber : Colors.white24,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              radius: highlight ? 30 : 24,
              backgroundColor: Colors.white10,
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
                  const Icon(Icons.person, color: Colors.white),
                )
                    : const Icon(Icons.person, color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 8),
          Text(
            "#${DateHelper.toBanglaNumber(user.rank.toString())}",
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user.name.toString(),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            "${DateHelper.toBanglaNumber(user.score.toString())} পয়েন্ট",
            style: TextStyle(
              color: Colors.white.withOpacity(0.75),
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}