import 'package:flutter/material.dart';
import 'package:flutter_quiz_app_getx/views/widgets/profile/info_row.dart';
import 'package:iconsax/iconsax.dart';

import '../../../model/profile/profile_model.dart';
import '../../../utils/helper/date_helper.dart';
import 'glass_card.dart';

class AccountInfo extends StatelessWidget {
  const AccountInfo({
    super.key,
    required this.p,
  });

  final ProfileModel? p;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          InfoRow(
            icon: Iconsax.user,
            title: "নাম",
            value: p!.name,
          ),
          const SizedBox(height: 10),
          InfoRow(
            icon: Iconsax.sms,
            title: "ইমেইল",
            value: p!.email,

          ),
          const SizedBox(height: 10),
          InfoRow(
            icon: Iconsax.calendar,
            title: "অ্যাকাউন্ট খোলার তারিখ",
            value: DateHelper.formatBanglaDateTime(p!.createdAt),
          ),
        ],
      ),
    );
  }
}
