import 'package:flutter/material.dart';

import '../home_widget/glass_card.dart';

class LastItem extends StatelessWidget {
  const LastItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline_rounded,
              color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "টিপস: নিয়মিত কুইজ খেললে স্কোর বাড়বে এবং র‍্যাঙ্কিং উপরে উঠবে",
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.80),
                fontSize: 13,
                height: 1.25,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
