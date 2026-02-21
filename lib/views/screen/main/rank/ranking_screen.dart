import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/ranking/ranking_controller.dart';
import '../../../shimmer/ranking_shimmer.dart';
import '../../../widgets/rank/error_view.dart';
import '../../../widgets/rank/full_rank.dart';
import '../../../widgets/rank/header_card.dart';
import '../../../widgets/rank/imoje_rank.dart';
import '../../../widgets/rank/rank_tile.dart';


class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(RankingController());

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        title: const Text("র‌্যাঙ্কিং"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: "রিফ্রেশ",
            onPressed: () => c.loadRanking(),
            icon: const Icon(Icons.refresh),
          ),
        ],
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
          child: Obx(() {

            if (c.isLoading.value) {
              return const RankingShimmer();
            }

            if (c.errorMessage.value.isNotEmpty) {
              return ErrorView(
                message: c.errorMessage.value,
                onRetry: c.loadRanking,
              );
            }

            if (c.list.isEmpty) {
              return ErrorView(
                message: "কোনো র‌্যাঙ্কিং ডাটা পাওয়া যায়নি",
                onRetry: c.loadRanking,
              );
            }

            final top1 = c.first;
            final top2 = c.second;
            final top3 = c.third;

            return RefreshIndicator(
              onRefresh: () async => c.loadRanking(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeaderCard(onInfo: () {

                    }),
                    const SizedBox(height: 14),

                    Text(
                      "টপ ৩",
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.95),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ImojeRank(top2: top2, top1: top1, top3: top3),

                    const SizedBox(height: 18),

                    FullRank(c: c),
                    const SizedBox(height: 12),

                    ListView.separated(
                      itemCount: c.list.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final u = c.list[index];
                        return RankTile(
                          user: u,
                          badge: _badgeForRank(u.rank),
                          isMe: false,
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  static String _badgeForRank(int rank) {
    if (rank == 1) return "🥇";
    if (rank == 2) return "🥈";
    if (rank == 3) return "🥉";
    return "⭐";
  }
}
















