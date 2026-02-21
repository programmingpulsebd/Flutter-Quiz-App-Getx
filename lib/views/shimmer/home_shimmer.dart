import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreenShimmer extends StatelessWidget {
  const HomeScreenShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final base = Colors.white.withOpacity(0.12);
    final highlight = Colors.white.withOpacity(0.28);

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Header card
          Shimmer.fromColors(
            baseColor: base,
            highlightColor: highlight,
            child: _GlassBox(
              height: 84,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const _Box(width: 52, height: 52, radius: 16),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _Line(width: 90, height: 12),
                        SizedBox(height: 10),
                        _Line(width: 180, height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ✅ Search bar shimmer (FIXED padding)
          Shimmer.fromColors(
            baseColor: base,
            highlightColor: highlight,
            child: _GlassBox(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: const [
                  _Box(width: 18, height: 18, radius: 6),
                  SizedBox(width: 10),
                  Expanded(child: _Line(width: double.infinity, height: 12)),
                  SizedBox(width: 10),
                  _Box(width: 18, height: 18, radius: 6),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),

          // ✅ Title Row shimmer
          Shimmer.fromColors(
            baseColor: base,
            highlightColor: highlight,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _Line(width: 90, height: 14),
                _Line(width: 60, height: 12),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ✅ Grid shimmer
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 12,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.95,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (_, __) {
              return Shimmer.fromColors(
                baseColor: base,
                highlightColor: highlight,
                child: const _CategoryCardShimmer(),
              );
            },
          ),

          const SizedBox(height: 18),

          // ✅ Tips card shimmer (FIXED padding + FIXED inner Column)
          Shimmer.fromColors(
            baseColor: base,
            highlightColor: highlight,
            child: _GlassBox(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: const [
                  _Box(width: 18, height: 18, radius: 6),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // ✅ IMPORTANT
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Line(width: double.infinity, height: 10),
                        SizedBox(height: 6), // ✅ 8 -> 6 (safe)
                        _Line(width: 220, height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------- Small Pieces ---------------- */

class _GlassBox extends StatelessWidget {
  const _GlassBox({
    required this.height,
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final double height;
  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.16)),
      ),
      child: child,
    );
  }
}

class _CategoryCardShimmer extends StatelessWidget {
  const _CategoryCardShimmer();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 0, 6, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              _Box(width: 24, height: 24, radius: 99),
              SizedBox(height: 8),
              _Line(width: 44, height: 8),
              SizedBox(height: 4),
              _Line(width: 28, height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.width, required this.height});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width == double.infinity ? null : width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

class _Box extends StatelessWidget {
  const _Box({required this.width, required this.height, required this.radius});
  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
