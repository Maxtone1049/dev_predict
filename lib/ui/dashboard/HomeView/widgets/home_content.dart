import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/Image/ImageView.dart';
import 'package:betspae/Common/Image/Model/ImageConfig.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/assets/app_image.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/fixed_odds_view.dart';
import 'package:betspae/ui/dashboard/HomeView/Views/free_bet_tips.dart';
import 'package:flutter/material.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeContent extends StatefulWidget {
  const HomeContent({super.key, required this.model});
  final ProfileViewmodel model;

  @override
  State<HomeContent> createState() => HomeContentState();
}

class HomeContentState extends State<HomeContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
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
      Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
        CurvedAnimation(
            parent: _ctrl, curve: Interval(start, end, curve: Curves.easeOut)),
      );

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top bar ────────────────────────────────────────────────────
          FadeTransition(
            opacity: _fade(0.0, 0.4),
            child: const TopBar(),
          ),
          Gap(height: 28.h),

          // ── Greeting ───────────────────────────────────────────────────
          FadeTransition(
            opacity: _fade(0.05, 0.45),
            child: SlideTransition(
              position: _slide(0.05, 0.45),
              child: Greeting(
                model: widget.model,
              ),
            ),
          ),
          Gap(height: 28.h),

          // ── Section label ──────────────────────────────────────────────
          FadeTransition(
            opacity: _fade(0.1, 0.5),
            child: const SectionLabel(label: 'Services'),
          ),
          Gap(height: 14.h),

          // ── Services grid ──────────────────────────────────────────────
          FadeTransition(
            opacity: _fade(0.15, 0.6),
            child: SlideTransition(
              position: _slide(0.15, 0.6),
              child: const ServicesGrid(),
            ),
          ),
          Gap(height: 36.h),

          // ── Others section ─────────────────────────────────────────────
          FadeTransition(
            opacity: _fade(0.35, 0.75),
            child: const SectionLabel(label: 'Others'),
          ),
          Gap(height: 14.h),

          FadeTransition(
            opacity: _fade(0.4, 0.85),
            child: SlideTransition(
              position: _slide(0.4, 0.85),
              child: const OthersSection(),
            ),
          ),
          const Gap(height: 80),
        ],
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ImageView(
          imageConfig: ImageConfig(
            imageURL: AppImage.logo,
            height: 40.h,
            imageType: ImageType.asset,
          ),
        ),
        // Notification bell with badge dot
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: AppColors.dividerColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.04 * 255).toInt()),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: ImageView(
                  imageConfig: ImageConfig(
                    imageURL: AppImage.notify,
                    imageType: ImageType.svg,
                    height: 28.h,
                  ),
                ),
              ),
            ),
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                width: 9,
                height: 9,
                decoration: const BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Greeting ─────────────────────────────────────────────────────────────────

class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.model});
  final ProfileViewmodel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good day, ${model.name} 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontFamily: AppFonts.pilate,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(height: 4.h),
                Text(
                  'Your winning tips are ready.',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12.sp,
                    fontFamily: AppFonts.pilate,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              'Explore',
              style: TextStyle(
                color: AppColors.ink,
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                fontFamily: AppFonts.pilate,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class SectionLabel extends StatelessWidget {
  final String label;
  const SectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3.w,
          height: 14.h,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        Gap(width: 8.w),
        Text(
          label,
          style: TextStyle(
            color: AppColors.ink,
            fontSize: 14.sp,
            fontFamily: AppFonts.pilate,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}

// ─── Services Grid ────────────────────────────────────────────────────────────

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Free Bet Tips card
        Expanded(
          child: ServiceCard(
            isDark: false,
            icon: AppImage.bettip,
            iconType: ImageType.asset,
            title: 'Free Bet\nTips',
            subtitle: 'Daily picks',
            accentColor: AppColors.accent,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FreeBetTipsView()),
            ),
          ),
        ),
        Gap(width: 12.w),
        // Fixed Correct Score card
        Expanded(
          child: ServiceCard(
            isDark: true,
            icon: AppImage.bell,
            iconType: ImageType.asset,
            title: 'Fixed\nCorrect Score',
            subtitle: 'Premium odds',
            accentColor: AppColors.accent,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FixedOddsView()),
            ),
          ),
        ),
      ],
    );
  }
}

class ServiceCard extends StatefulWidget {
  final bool isDark;
  final String icon;
  final ImageType iconType;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.isDark,
    required this.icon,
    required this.iconType,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  State<ServiceCard> createState() => ServiceCardState();
}

class ServiceCardState extends State<ServiceCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.isDark ? AppColors.cardDark : AppColors.surface;
    final titleColor = widget.isDark ? Colors.white : AppColors.ink;
    final subtitleColor = widget.isDark ? Colors.white38 : AppColors.inkLight;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          height: 170.h,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color:
                  widget.isDark ? Colors.transparent : AppColors.dividerColor,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.18 * 255).toInt()),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon pill
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: widget.accentColor.withAlpha((0.12 * 255).toInt()),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: ImageView(
                  imageConfig: ImageConfig(
                    imageURL: widget.icon,
                    imageType: widget.iconType,
                    width: 22.w,
                    height: 22.h,
                  ),
                ),
              ),
              const Spacer(),
              TextView(
                config: TextViewConfig(
                  text: widget.title,
                  color: titleColor,
                  fontSize: 15,
                  fontFamily: AppFonts.pilate,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Gap(height: 4.h),
              Row(
                children: [
                  Text(
                    widget.subtitle,
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 11.sp,
                      fontFamily: AppFonts.pilate,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: widget.accentColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 13.sp,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Others Section ───────────────────────────────────────────────────────────
class OthersSection extends StatelessWidget {
  const OthersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      OtherItem(
        image: AppImage.calender,
        caption: 'Weekly Fixed Odd',
        subtitle: 'Updated every Monday',
        // onTap: () => showDialog(
        //   context: context,
        //   builder: (_) => CodeCheckDialog(whatFor: 'Weekly'),
        // ),
        onTap: () => PageRouter.pushNamed(Routes.weeklyOddsView),
      ),
      OtherItem(
        image: AppImage.note,
        caption: "Monthly Plan",
        subtitle: 'Full month strategy',
        // onTap: () => showDialog(
        //   context: context,
        //   builder: (_) => CodeCheckDialog(whatFor: 'Monthly'),
        // ),
        onTap: () => PageRouter.pushNamed(Routes.monthlyPlanView),
      ),
      OtherItem(
        image: AppImage.whatsapplogo,
        caption: 'Subscription Plans',
        subtitle: 'Unlock premium access',
        isLast: true,
        onTap: () => PageRouter.pushNamed(Routes.paymentPlansView),
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.04 * 255).toInt()),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: items.map((item) => item).toList(),
      ),
    );
  }
}

class OtherItem extends StatefulWidget {
  final String image;
  final String caption;
  final String subtitle;
  final VoidCallback onTap;
  final bool isLast;

  const OtherItem({
    super.key,
    required this.image,
    required this.caption,
    required this.subtitle,
    required this.onTap,
    this.isLast = false,
  });

  @override
  State<OtherItem> createState() => OtherItemState();
}

class OtherItemState extends State<OtherItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: _pressed ? AppColors.bg : Colors.transparent,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
              child: Row(
                children: [
                  // Icon container
                  Container(
                    width: 42.w,
                    height: 42.h,
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: AppColors.dividerColor),
                    ),
                    child: Center(
                      child: ImageView(
                        imageConfig: ImageConfig(
                          imageURL: widget.image,
                          imageType: widget.caption.contains('Plans')
                              ? ImageType.asset
                              : ImageType.svg,
                          width: 22.w,
                          height: 22.h,
                        ),
                      ),
                    ),
                  ),
                  Gap(width: 14.w),
                  // Text block
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.caption,
                          style: TextStyle(
                            color: AppColors.ink,
                            fontSize: 14.sp,
                            fontFamily: AppFonts.pilate,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Gap(height: 2.h),
                        Text(
                          widget.subtitle,
                          style: TextStyle(
                            color: AppColors.inkLight,
                            fontSize: 11.sp,
                            fontFamily: AppFonts.pilate,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrow
                  Container(
                    width: 28.w,
                    height: 28.h,
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.dividerColor),
                    ),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 16.sp,
                      color: AppColors.inkMid,
                    ),
                  ),
                ],
              ),
            ),
            if (!widget.isLast)
              Divider(
                height: 1,
                thickness: 1,
                indent: 72.w,
                endIndent: 18.w,
                color: AppColors.dividerColor,
              ),
          ],
        ),
      ),
    );
  }
}
