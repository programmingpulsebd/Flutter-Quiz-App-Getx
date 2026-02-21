import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  // ✅ তোমার নিজের info বসিয়ে দাও
  static const String supportEmail = "xyz2024@gmail.com";
  static const String supportPhone = "+8801746428299";
  static const String whatsappPhone = "+8801746428299";
  static const String facebookUrl = "https://www.facebook.com/iamabdulahad01";
  static const String websiteUrl = "https://www.youtube.com/@programmingpulsebd";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("সাপোর্ট"),
        scrolledUnderElevation: 0,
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
              Color(0xFF1B6A6A),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _GlassCard(
                  child: Row(
                    children: [
                      Container(
                        height: 52,
                        width: 52,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white.withOpacity(0.18)),
                        ),
                        child: const Icon(Icons.support_agent_rounded,
                            color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "হেল্প / যোগাযোগ",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.95),
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "যেকোনো সমস্যা হলে আমাদের সাথে যোগাযোগ করুন",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.75),
                                fontSize: 13,
                                height: 1.2,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                _GlassCard(
                  child: Column(
                    children: [
                      _ActionTile(
                        icon: Icons.email_rounded,
                        title: "ইমেইল করুন",
                        subtitle: supportEmail,
                        onTap: () => _launchUri("mailto:$supportEmail"),
                      ),
                      const _DividerLine(),
                      _ActionTile(
                        icon: Icons.call_rounded,
                        title: "কল করুন",
                        subtitle: supportPhone,
                        onTap: () => _launchUri("tel:$supportPhone"),
                      ),
                      const _DividerLine(),
                      _ActionTile(
                        icon: Icons.chat_rounded,
                        title: "WhatsApp",
                        subtitle: whatsappPhone,
                        onTap: () => _launchUri("https://wa.me/${_wa(whatsappPhone)}"),
                      ),
                      const _DividerLine(),
                      _ActionTile(
                        icon: Icons.public_rounded,
                        title: "Website",
                        subtitle: "Visit our website",
                        onTap: () => _launchUri(websiteUrl),
                      ),
                      const _DividerLine(),
                      _ActionTile(
                        icon: Icons.facebook_rounded,
                        title: "Facebook Page",
                        subtitle: "Message us on Facebook",
                        onTap: () => _launchUri(facebookUrl),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  "FAQ",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.95),
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),

                _GlassCard(
                  child: Column(
                    children: const [
                      _FaqItem(
                        q: "১) কুইজ শুরু হবে কীভাবে?",
                        a: "Home থেকে ক্যাটাগরি সিলেক্ট করে Start চাপলেই কুইজ শুরু হবে।",
                      ),
                      _DividerLine(),
                      _FaqItem(
                        q: "২) স্কোর আপডেট হচ্ছে না কেন?",
                        a: "ইন্টারনেট কানেকশন চেক করুন। তারপর আবার লগইন করে চেষ্টা করুন।",
                      ),
                      _DividerLine(),
                      _FaqItem(
                        q: "৩) ছবি আপলোড কাজ করছে না?",
                        a: "Permission (Camera/Photos) অন আছে কিনা Settings থেকে চেক করুন।",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                Center(
                  child: Text(
                    "© ${DateTime.now().year} Your App",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.65),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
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

  static String _wa(String phone) => phone.replaceAll("+", "").replaceAll(" ", "");

  static Future<void> _launchUri(String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok) {
      Get.snackbar(
        "দুঃখিত",
        "এই অপশনটি ওপেন করা যাচ্ছে না",
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
    }
  }
}

/* ---------------- UI Helpers ---------------- */

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 26,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.16)),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.95),
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.72),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: Colors.white.withOpacity(0.75)),
          ],
        ),
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.white.withOpacity(0.10),
    );
  }
}

class _FaqItem extends StatelessWidget {
  const _FaqItem({required this.q, required this.a});
  final String q;
  final String a;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          q,
          style: TextStyle(
            color: Colors.white.withOpacity(0.95),
            fontWeight: FontWeight.w900,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          a,
          style: TextStyle(
            color: Colors.white.withOpacity(0.78),
            fontWeight: FontWeight.w600,
            height: 1.35,
            fontSize: 12.5,
          ),
        ),
      ],
    );
  }
}
