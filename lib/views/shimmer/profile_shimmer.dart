import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {

    final base = Colors.white.withOpacity(0.14);
    final highlight = Colors.white.withOpacity(0.28);

    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
           _GlassCard(
            child: Column(
              children: [
                _ShimmerAvatar(),
                SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(child: _ShimmerMiniStat()),
                    SizedBox(width: 12),
                    Expanded(child: _ShimmerMiniStat()),
                  ],
                ),
                SizedBox(height: 14),
                _ShimmerButton(),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const _GlassCard(
            child: Column(
              children: [
                _ShimmerInfoRow(),
                SizedBox(height: 10),
                _ShimmerInfoRow(),
                SizedBox(height: 10),
                _ShimmerInfoRow(),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _ShimmerSectionTitle(),
          const SizedBox(height: 10),
          _GlassCard(
            child: Column(
              children: [
                const _ShimmerSettingTile(),
                _DividerLine(),
                const _ShimmerSettingTile(),
                _DividerLine(),
                const _ShimmerSettingTile(),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const _ShimmerSectionTitle(),
          const SizedBox(height: 10),
          const _GlassCard(
            child: Column(
              children: [
                _ShimmerSettingTile(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerBox extends StatelessWidget {
  const _ShimmerBox({required this.h, this.w, this.r = 14});
  final double h;
  final double? w;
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

class _ShimmerAvatar extends StatelessWidget {
  const _ShimmerAvatar();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        _ShimmerBox(h: 112, w: 112, r: 56),
        SizedBox(height: 12),
        _ShimmerBox(h: 18, w: 160, r: 10),
        SizedBox(height: 8),
        _ShimmerBox(h: 14, w: 200, r: 10),
      ],
    );
  }
}

class _ShimmerMiniStat extends StatelessWidget {
  const _ShimmerMiniStat();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.14)),
      ),
      child: Row(
        children: const [
          _ShimmerBox(h: 38, w: 38, r: 14),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ShimmerBox(h: 12, w: 60, r: 8),
                SizedBox(height: 8),
                _ShimmerBox(h: 16, w: 90, r: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerButton extends StatelessWidget {
  const _ShimmerButton();

  @override
  Widget build(BuildContext context) {
    return const _ShimmerBox(h: 46, w: double.infinity, r: 16);
  }
}

class _ShimmerInfoRow extends StatelessWidget {
  const _ShimmerInfoRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.10),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.14)),
      ),
      child: Row(
        children: const [
          _ShimmerBox(h: 22, w: 22, r: 8),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ShimmerBox(h: 12, w: 90, r: 8),
                SizedBox(height: 8),
                _ShimmerBox(h: 14, w: 180, r: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShimmerSectionTitle extends StatelessWidget {
  const _ShimmerSectionTitle();

  @override
  Widget build(BuildContext context) {
    return const _ShimmerBox(h: 14, w: 110, r: 8);
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 28,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: child,
    );
  }
}


class _ShimmerSettingTile extends StatelessWidget {
  const _ShimmerSettingTile();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const _ShimmerBox(h: 42, w: 42, r: 14),
      title: const _ShimmerBox(h: 14, w: 160, r: 8),
      subtitle: const Padding(
        padding: EdgeInsets.only(top: 8),
        child: _ShimmerBox(h: 12, w: 220, r: 8),
      ),
      trailing: const _ShimmerBox(h: 18, w: 18, r: 6),
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: Colors.white.withOpacity(0.14),
      height: 1,
    );
  }
}
