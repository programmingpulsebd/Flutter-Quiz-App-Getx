import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.95),
        fontSize: 14,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.4,
      ),
    );
  }
}