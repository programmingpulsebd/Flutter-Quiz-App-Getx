import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class RankingShimmer extends StatelessWidget {
  const RankingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final base = Colors.white.withOpacity(0.14);
    final highlight = Colors.white.withOpacity(0.28);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card (match _HeaderCard height)
            const _GlassBox(h: 84, r: 22),
            const SizedBox(height: 14),

            // "Top 3" title
            const _Line(h: 14, w: 70, r: 8),
            const SizedBox(height: 12),

            // Top 3 Row (match _TopCard layout)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Expanded(child: _TopCardShimmer(small: true)),
                SizedBox(width: 12),
                Expanded(child: _TopCardShimmer(small: false)), // highlight (bigger avatar)
                SizedBox(width: 12),
                Expanded(child: _TopCardShimmer(small: true)),
              ],
            ),

            const SizedBox(height: 18),

            // List header row: "সব র‌্যাঙ্কিং" + "মোট:"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _Line(h: 14, w: 110, r: 8),
                _Line(h: 12, w: 70, r: 8),
              ],
            ),

            const SizedBox(height: 12),

            // Ranking tiles shimmer (match _RankTile)
            ...List.generate(
              8,
                  (i) => const Padding(
                padding: EdgeInsets.only(bottom: 10),
                child: _RankTileShimmer(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------- Shimmer Pieces ---------------- */

class _GlassBox extends StatelessWidget {
  const _GlassBox({required this.h, this.w = double.infinity, this.r = 18});
  final double h;
  final double w;
  final double r;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.h, required this.w, this.r = 10});
  final double h;
  final double w;
  final double r;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: h,
      width: w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r),
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}

/* ---------------- Top Card Shimmer ---------------- */

class _TopCardShimmer extends StatelessWidget {
  const _TopCardShimmer({required this.small});
  final bool small;

  @override
  Widget build(BuildContext context) {
    final avatar = small ? 48.0 : 60.0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: Column(
        children: [
          // badge
          const _Line(h: 18, w: 26, r: 6),
          const SizedBox(height: 10),

          // avatar with border 느낌
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.25), width: 2),
            ),
            child: _Circle(size: avatar),
          ),

          const SizedBox(height: 10),

          // rank text (#1)
          const _Line(h: 14, w: 46, r: 8),
          const SizedBox(height: 8),

          // name
          const _Line(h: 12, w: double.infinity, r: 8),
          const SizedBox(height: 8),

          // points
          const _Line(h: 10, w: 70, r: 8),
        ],
      ),
    );
  }
}

/* ---------------- Rank Tile Shimmer ---------------- */

class _RankTileShimmer extends StatelessWidget {
  const _RankTileShimmer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: Row(
        children: [
          // rank number area (SizedBox width 30 in real UI)
          const SizedBox(
            width: 30,
            child: Center(child: _Line(h: 14, w: 18, r: 6)),
          ),
          const SizedBox(width: 8),

          // avatar (radius 20)
          const _Circle(size: 40),
          const SizedBox(width: 12),

          // name + points
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _Line(h: 14, w: 140, r: 8),
                SizedBox(height: 6),
                _Line(h: 12, w: 90, r: 8),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // badge emoji space
          const _Line(h: 18, w: 18, r: 6),
          const SizedBox(width: 8),

          // chevron
          const _Line(h: 18, w: 18, r: 6),
        ],
      ),
    );
  }
}
