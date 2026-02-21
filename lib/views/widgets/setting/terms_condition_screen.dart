import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("টার্মস & কন্ডিশন"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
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
                        child: const Icon(
                          Icons.description_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "ব্যবহারের শর্তাবলী",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.95),
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "অ্যাপ ব্যবহারের আগে শর্তগুলো পড়ে নিন।",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.75),
                                fontSize: 13,
                                height: 1.25,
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

                _Section(
                  title: "১) শর্ত গ্রহণ",
                  body:
                  "এই অ্যাপ ব্যবহার করলে আপনি আমাদের শর্তাবলী মেনে নিচ্ছেন। শর্তাবলীতে পরিবর্তন হলে তা কার্যকর হবে প্রকাশের সাথে সাথে।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "২) অ্যাকাউন্ট ও নিরাপত্তা",
                  body:
                  "আপনার অ্যাকাউন্টের তথ্য (ইমেইল/পাসওয়ার্ড) গোপন রাখুন। আপনার অ্যাকাউন্টে অননুমোদিত ব্যবহার হলে দায়ভার আপনার।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "৩) কনটেন্ট ও কুইজ",
                  body:
                  "কুইজ প্রশ্ন/উত্তর শিক্ষামূলক উদ্দেশ্যে। কোনো ভুল/অসম্পূর্ণতা থাকলে আমরা সংশোধন করার অধিকার রাখি।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "৪) স্কোর ও র‍্যাঙ্কিং",
                  body:
                  "স্কোর ও র‍্যাঙ্কিং সিস্টেম অ্যাপের নিয়ম অনুযায়ী গণনা হয়। সন্দেহজনক কার্যকলাপ/চিটিং শনাক্ত হলে অ্যাকাউন্ট সীমাবদ্ধ করা হতে পারে।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "৫) নিষিদ্ধ ব্যবহার",
                  body:
                  "অ্যাপের কোনো অংশ ভাঙা/হ্যাক করা, অনৈতিক উপায়ে স্কোর বাড়ানো, স্প্যাম বা ক্ষতিকর কার্যকলাপ সম্পূর্ণ নিষিদ্ধ।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "৬) দায় সীমাবদ্ধতা",
                  body:
                  "অ্যাপ ব্যবহারের ফলে কোনো প্রত্যক্ষ/পরোক্ষ ক্ষতির জন্য আমরা দায়ী নই। তবে আমরা সর্বোচ্চ চেষ্টা করি ভালো সার্ভিস দিতে।",
                ),
                const SizedBox(height: 12),

                _Section(
                  title: "৭) যোগাযোগ",
                  body:
                  "শর্তাবলী নিয়ে কোনো প্রশ্ন থাকলে সাপোর্ট সেকশন থেকে আমাদের সাথে যোগাযোগ করুন।",
                ),

                const SizedBox(height: 18),

                _GlassCard(
                  child: Row(
                    children: [
                      Icon(Icons.info_outline_rounded, color: Colors.white.withOpacity(0.9)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "এই শর্তাবলী একটি ডেমো টেমপ্লেট। তুমি চাইলে তোমার কোম্পানি/অ্যাপ অনুযায়ী কনটেন্ট বদলে দাও।",
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontWeight: FontWeight.w600,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text("ফিরে যান"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.14),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(color: Colors.white.withOpacity(0.18)),
                      ),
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

/* ---------------- Widgets ---------------- */

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child, this.padding = const EdgeInsets.all(16)});
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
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

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      padding: const EdgeInsets.all(14),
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
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              color: Colors.white.withOpacity(0.78),
              fontWeight: FontWeight.w600,
              height: 1.35,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}