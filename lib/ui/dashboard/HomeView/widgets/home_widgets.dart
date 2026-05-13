import 'package:betspae/assets/app_colors.dart';
import 'package:flutter/material.dart';

Widget buildAppBar(BuildContext context) {
  return SliverAppBar(
    backgroundColor: AppColors.primary,
    elevation: 0,
    expandedHeight: 0,
    pinned: true,
    leading: IconButton(
      icon: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.divider),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.arrow_back_ios_new_rounded,
            size: 14, color: AppColors.textSecondary),
      ),
      onPressed: () => Navigator.maybePop(context),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 16),
        child: TextButton(
          onPressed: () {},
          child: const Text(
            'Compare',
            style: TextStyle(color: AppColors.gold, fontSize: 13),
          ),
        ),
      ),
    ],
  );
}

Widget buildTrustRow() {
  const items = [
    (Icons.lock_outline_rounded, 'Secure Payment'),
    (Icons.autorenew_rounded, 'Cancel Anytime'),
    (Icons.verified_outlined, 'Guaranteed'),
  ];
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: items.map((item) {
      return Column(
        children: [
          Icon(item.$1, size: 18, color: AppColors.textSecondary),
          const SizedBox(height: 6),
          Text(
            item.$2,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              letterSpacing: 0.3,
            ),
          ),
        ],
      );
    }).toList(),
  );
}
