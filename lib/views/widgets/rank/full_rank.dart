import 'package:flutter/material.dart';

import '../../../../controller/ranking/ranking_controller.dart';
import '../../../../utils/helper/date_helper.dart';

class FullRank extends StatelessWidget {
  const FullRank({
    super.key,
    required this.c,
  });

  final RankingController c;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "সব র‌্যাঙ্কিং",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.95),
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          "মোট: ${DateHelper.toBanglaNumber(c.list.length.toString())}",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.75),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
