import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/rank/top_card.dart';
import '../../../../model/ranking/ranking_user_model.dart';

class ImojeRank extends StatelessWidget {
  const ImojeRank({
    super.key,
    required this.top2,
    required this.top1,
    required this.top3,
  });

  final RankingUserModel? top2;
  final RankingUserModel? top1;
  final RankingUserModel? top3;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: TopCard(
            user: top2,
            badge: "🥈",
            highlight: false,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TopCard(
            user: top1,
            badge: "🥇",
            highlight: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TopCard(
            user: top3,
            badge: "🥉",
            highlight: false,
          ),
        ),
      ],
    );
  }
}
