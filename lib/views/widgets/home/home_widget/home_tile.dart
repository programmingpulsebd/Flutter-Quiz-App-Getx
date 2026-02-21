import 'package:flutter/material.dart';
import '../../../../controller/category/categories_controller.dart';
import '../../../../utils/helper/date_helper.dart';

class HomeTile extends StatelessWidget {
  const HomeTile({super.key, required this.catController});

  final CategoriesController catController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "ক্যাটাগরি",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.95),
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          "মোট: ${DateHelper.toBanglaNumber(catController.categories.length.toString())}",
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.70),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
