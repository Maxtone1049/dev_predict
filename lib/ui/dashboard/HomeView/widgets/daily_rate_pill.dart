import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';
import 'package:flutter/material.dart';


class DailyRatePill extends StatelessWidget {
  final Plan plan;
  final bool selected;

  const DailyRatePill({super.key, required this.plan, required this.selected});

  @override
  Widget build(BuildContext context) {
    final rate = plan.dailyRate;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color:
            selected ? AppColors.goldDim : AppColors.divider.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              selected ? AppColors.gold.withOpacity(0.4) : Colors.transparent,
        ),
      ),
      child: Column(
        children: [
          Text(
            '\$${rate.toStringAsFixed(2)}',
            style: TextStyle(
              color: selected ? AppColors.goldLight : AppColors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            'per day',
            style: TextStyle(
              color: selected
                  ? AppColors.gold.withOpacity(0.7)
                  : AppColors.textSecondary,
              fontSize: 9,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
