import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/AppUtils/app_helpers.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_res_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SuccessSheet extends StatelessWidget {
  final SubscribePlanResModel? subscriptionData;

  const SuccessSheet({super.key, this.subscriptionData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 32, 28, 48),
      decoration: const BoxDecoration(
        color: AppColors.navyCard,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: AppColors.gold, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.goldDim,
                shape: BoxShape.circle,
                border: Border.all(
                    color: AppColors.gold.withAlpha((0.4 * 225).toInt()),
                    width: 1.5),
              ),
              child: const Icon(Icons.check_rounded,
                  color: AppColors.gold, size: 30),
            ),
          ),
          const Gap(height: 20),
          TextView(
            config: TextViewConfig(
              text: 'You\'re all set!, Proceed to make Payment',
              fontSize: 24,
              color: AppColors.textPrimary,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w300,
            ),
          ),
          const Gap(height: 20),
          GestureDetector(
            onTap: () {
              AppHelpers.copy(subscriptionData?.payAddress ?? '');
            },
            child: Row(
              children: [
                TextView(
                    config: TextViewConfig(
                  text: 'Payment Address:',
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  textOverflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w400,
                )),
                const Gap(width: 10),
                Icon(Icons.copy, size: 20.sp, color: AppColors.textSecondary),
              ],
            ),
          ),
          const Gap(
            height: 10,
          ),
          TextView(
              config: TextViewConfig(
            text: '${subscriptionData?.payAddress}',
            fontSize: 14,
            color: AppColors.textSecondary,
            textOverflow: TextOverflow.ellipsis,
            fontWeight: FontWeight.w400,
          )),
          const Gap(
            height: 20,
          ),
          TextView(
            config: TextViewConfig(
              text: 'Amount: ${subscriptionData?.payAmount}',
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(
            height: 20,
          ),
          TextView(
            config: TextViewConfig(
              text:
                  'Payment Currency/ Network: ${subscriptionData?.payCurrency}',
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(height: 20),
          TextView(
            config: TextViewConfig(
              text: 'Payment Status: ${subscriptionData?.status}',
              fontSize: 14,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Gap(height: 28),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.gold, AppColors.goldLight],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextButton(
                onPressed: () => {
                  PageRouter.pop(),
                  PageRouter.pushReplacement(Routes.dashboardView),
                },
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
