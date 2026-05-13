import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/Profile/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Animation<double> _fade(double start, double end) => CurvedAnimation(
        parent: _ctrl,
        curve: Interval(start, end, curve: Curves.easeOut),
      );

  Animation<Offset> _slide(double start, double end) =>
      Tween<Offset>(begin: const Offset(0, 0.07), end: Offset.zero).animate(
        CurvedAnimation(
            parent: _ctrl, curve: Interval(start, end, curve: Curves.easeOut)),
      );

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              backgroundColor: AppColors.bg,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 40.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Top bar ────────────────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.0, 0.4),
                      child: TopBarWidget(
                        model: model,
                      ),
                    ),
                    SizedBox(height: 28.h),

                    // ── Avatar + name ──────────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.05, 0.45),
                      child: SlideTransition(
                        position: _slide(0.05, 0.45),
                        child: AvatarSection(user: model),
                      ),
                    ),
                    SizedBox(height: 24.h),

                    // ── Info card ──────────────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.15, 0.55),
                      child: SlideTransition(
                        position: _slide(0.15, 0.55),
                        child: InfoCard(user: model),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // ── Subscription card ──────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.25, 0.65),
                      child: SlideTransition(
                        position: _slide(0.25, 0.65),
                        child: SubscriptionCard(user: model),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    // ── Menu items ─────────────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.4, 0.8),
                      child: SlideTransition(
                        position: _slide(0.4, 0.8),
                        child: const MenuSection(),
                      ),
                    ),
                    SizedBox(height: 28.h),

                    // ── Logout ─────────────────────────────────────────────────
                    FadeTransition(
                      opacity: _fade(0.55, 0.9),
                      child: LogoutButton(
                        model: model,
                      ),
                    ),
                    const Gap(
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
