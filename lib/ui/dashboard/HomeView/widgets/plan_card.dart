import 'package:flutter/material.dart';

import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';

class PlanCard extends StatefulWidget {
  final PlanResModel plan;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback onSelect;
  final VoidCallback onPurchase;

  const PlanCard({
    super.key,
    required this.plan,
    required this.isSelected,
    required this.isLoading,
    required this.onSelect,
    required this.onPurchase,
  });

  @override
  State<PlanCard> createState() => PlanCardState();
}

class PlanCardState extends State<PlanCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressCtrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.975).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final plan = widget.plan;
    final selected = widget.isSelected;

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) {
        _pressCtrl.reverse();
        widget.onSelect();
      },
      onTapCancel: () => _pressCtrl.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: selected ? AppColors.navyCard : AppColors.navyCardAlt,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.gold : AppColors.divider,
              width: selected ? 1.5 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.12),
                      blurRadius: 24,
                      spreadRadius: -2,
                      offset: const Offset(0, 8),
                    )
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCardTop(plan, selected),
              _buildDivider(),
              // _buildPerks(plan),
              _buildDivider(),
              _buildCardBottom(plan, selected),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardTop(PlanResModel plan, bool selected) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      plan.name.toString(),
                      style: TextStyle(
                        color: selected
                            ? AppColors.goldLight
                            : AppColors.textSecondary,
                        fontSize: 11,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${plan.price}',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 42,
                        fontWeight: FontWeight.w200,
                        letterSpacing: -2,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6, left: 4),
                      child: Text(
                        '/ ${plan.duration}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  plan.duration == 'month'
                      ? 'Billed monthly. Cancel anytime.'
                      : 'Billed yearly. Save 20%.',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }

  Widget _buildDivider() => Container(
        height: 1,
        color: AppColors.divider,
      );

  // Widget _buildPerks(PlanResModel plan) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
  //     child: Column(
  //       children: plan.currency
  //           .map((perk) => Padding(
  //                 padding: const EdgeInsets.symmetric(vertical: 5),
  //                 child: Row(
  //                   children: [
  //                     Container(
  //                       width: 18,
  //                       height: 18,
  //                       decoration: const BoxDecoration(
  //                         color: AppColors.goldDim,
  //                         shape: BoxShape.circle,
  //                       ),
  //                       child: const Icon(Icons.check_rounded,
  //                           size: 11, color: AppColors.gold),
  //                     ),
  //                     const SizedBox(width: 12),
  //                     Text(
  //                       perk,
  //                       style: const TextStyle(
  //                         color: AppColors.textPrimary,
  //                         fontSize: 13.5,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ))
  //           .toList(),
  //     ),
  //   );
  // }

  Widget _buildCardBottom(PlanResModel plan, bool selected) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          decoration: BoxDecoration(
            gradient: selected
                ? const LinearGradient(
                    colors: [AppColors.gold, AppColors.goldLight],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            color: selected
                ? null
                : AppColors.divider.withAlpha((0.5 * 225).toInt()),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: widget.isLoading ? null : widget.onPurchase,
              child: Center(
                child: widget.isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: selected ? AppColors.navy : AppColors.gold,
                        ),
                      )
                    : Text(
                        selected ? 'Get ${plan.name} →' : 'Select Plan',
                        style: TextStyle(
                          color: selected
                              ? AppColors.navy
                              : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          letterSpacing: 0.2,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
