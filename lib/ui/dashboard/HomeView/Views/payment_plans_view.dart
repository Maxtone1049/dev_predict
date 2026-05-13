import 'dart:math' as math;

import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/HomeView/model/plan_res_model.dart';
import 'package:betspae/ui/dashboard/HomeView/model/subscribe_plan_model.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_widgets.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/plan_card.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class PaymentPlansView extends StatefulWidget {
  const PaymentPlansView({super.key});

  @override
  State<PaymentPlansView> createState() => _PaymentPlansViewState();
}

class _PaymentPlansViewState extends State<PaymentPlansView>
    with TickerProviderStateMixin {
  late final AnimationController _headerCtrl;
  late final AnimationController _cardsCtrl;
  String? _selectedId;
  String? _loadingId;

  @override
  void initState() {
    super.initState();
    _headerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _cardsCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    Future.delayed(const Duration(milliseconds: 250), () {
      if (mounted) _cardsCtrl.forward();
    });
  }

  @override
  void dispose() {
    _headerCtrl.dispose();
    _cardsCtrl.dispose();
    super.dispose();
  }

  Future<void> handlePurchase(PlanResModel plan, ProfileViewmodel mode) async {
    setState(() => _loadingId = plan.id);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _loadingId = null);
    await mode.payPlan(SubscribePlanModel(plan: plan.id), context);
  }

  // void showSuccessSheet(PlanResModel plan) {
  //   showModalBottomSheet(
  //     context: context,
  //     backgroundColor: Colors.transparent,
  //     builder: (_) => SuccessSheet(plan: plan),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => ProfileViewmodel(),
        disposeViewModel: false,
        onViewModelReady: (model) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            model.getPlansList();
          });
        },
        builder: (context, model, child) {
          return BodyWidget(
            config: BodyConfig(
                backgroundColor: AppColors.bg,
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    buildAppBar(context),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          buildHeader(),
                          const SizedBox(height: 36),
                          ...buildPlanCards(model),
                          const SizedBox(height: 32),
                          buildTrustRow(),
                        ]),
                      ),
                    ),
                  ],
                )),
          );
        });
  }

  Widget buildHeader() {
    return FadeTransition(
      opacity: CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: _headerCtrl, curve: Curves.easeOut)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.goldDim,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: AppColors.gold.withAlpha((0.3 * 225).toInt())),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'CHOOSE YOUR PLAN',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
                      letterSpacing: 1.8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Unlock the\nfull experience.',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 36,
                fontWeight: FontWeight.w300,
                height: 1.15,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Premium tools, zero limits. Pick the plan\nthat fits your rhythm.',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 15,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> buildPlanCards(ProfileViewmodel model) {
    return model.isBusy
        ? List.generate(
            2,
            (index) => Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  height: 140,
                  decoration: BoxDecoration(
                    color: AppColors.grey300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ))
        : List.generate(model.getPlans?.length ?? 0, (i) {
            final plan = model.getPlans![i];
            final delay = i * 0.15;
            final animation = CurvedAnimation(
              parent: _cardsCtrl,
              curve: Interval(delay, math.min(delay + 0.6, 1.0),
                  curve: Curves.easeOutCubic),
            );
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.12),
                    end: Offset.zero,
                  ).animate(animation),
                  child: PlanCard(
                    plan: plan,
                    isSelected: _selectedId == plan.id,
                    isLoading: _loadingId == plan.id,
                    onSelect: () => setState(() => _selectedId = plan.id),
                    onPurchase: () => setState(() {
                      _loadingId = plan.id;
                      handlePurchase(plan, model);
                    }),
                  ),
                ),
              ),
            );
          });
  }
}
