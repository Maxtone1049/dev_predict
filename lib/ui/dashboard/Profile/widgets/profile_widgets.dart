import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/dashboard/dashboard_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stacked/stacked.dart';

class TopBarWidget extends StatelessWidget {
  const TopBarWidget({super.key, required this.model});
  final ProfileViewmodel model;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextView(
          config: TextViewConfig(
            text: 'Profile',
            color: AppColors.ink,
            fontSize: 17,
            fontFamily: AppFonts.pilate,
            fontWeight: FontWeight.w500,
            letterSpacing: -0.3,
          ),
        ),
        GestureDetector(
          onTap: () {
            PageRouter.pushNamed(Routes.editProfileView,
                args: EditProfileViewArguments(model: model));
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColors.dividerColor),
            ),
            child: Row(
              children: [
                Icon(Icons.edit_outlined, size: 13.sp, color: AppColors.inkMid),
                SizedBox(width: 6.w),
                TextView(
                  config: TextViewConfig(
                    text: 'Edit',
                    color: AppColors.inkMid,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Avatar Section ───────────────────────────────────────────────────────────

class AvatarSection extends StatelessWidget {
  final ProfileViewmodel user;
  const AvatarSection({super.key, required this.user});

  String get _initials {
    final parts = user.name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          // Avatar ring
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [AppColors.accent, AppColors.accentDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Container(
              width: 80.w,
              height: 80.w,
              decoration: const BoxDecoration(
                color: AppColors.cardDark,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: TextView(
                  config: TextViewConfig(
                    text: _initials,
                    color: AppColors.accent,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: AppFonts.pilate,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 14.h),
        ],
      ),
    );
  }
}

// ─── Info Card ────────────────────────────────────────────────────────────────

class InfoCard extends StatelessWidget {
  final ProfileViewmodel user;
  const InfoCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          InfoRow(
            icon: Icons.person_outline_rounded,
            label: 'Full Name',
            value: user.name,
          ),
          Divider(
              height: 1,
              thickness: 1,
              indent: 56.w,
              endIndent: 18.w,
              color: AppColors.dividerColor),
          InfoRow(
            icon: Icons.mail_outline_rounded,
            label: 'Email',
            value: user.email,
          ),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, size: 16.sp, color: AppColors.inkMid),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  config: TextViewConfig(
                    text: label,
                    color: AppColors.inkLight,
                    fontSize: 10.sp,
                    fontFamily: AppFonts.pilate,
                    letterSpacing: 0.4,
                  ),
                ),
                SizedBox(height: 2.h),
                TextView(
                  config: TextViewConfig(
                    text: value,
                    color: AppColors.ink,
                    fontSize: 13.5.sp,
                    fontFamily: AppFonts.pilate,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Subscription Card ────────────────────────────────────────────────────────

class SubscriptionCard extends StatelessWidget {
  final ProfileViewmodel user;
  const SubscriptionCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return user.subscriptionPlan != 'free'
        ? ActivePlanCard(user: user)
        : const NoSubscriptionCard();
  }
}

class ActivePlanCard extends StatelessWidget {
  final ProfileViewmodel user;
  const ActivePlanCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Label
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(Icons.verified_outlined,
                        size: 14.sp, color: AppColors.accent),
                  ),
                  SizedBox(width: 10.w),
                  TextView(
                    config: TextViewConfig(
                      text: 'CURRENT PLAN',
                      color: AppColors.accent,
                      fontSize: 10.sp,
                      fontFamily: AppFonts.pilate,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              // Active badge
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(color: AppColors.accent.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 5.w),
                    TextView(
                      config: TextViewConfig(
                        text: 'Active',
                        color: AppColors.accent,
                        fontSize: 10.sp,
                        fontFamily: AppFonts.pilate,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          TextView(
            config: TextViewConfig(
              text: user.email,
              color: Colors.white,
              fontSize: 22.sp,
              fontFamily: AppFonts.pilate,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              Icon(Icons.calendar_today_outlined,
                  size: 12.sp, color: AppColors.textSecondary),
              SizedBox(width: 6.w),
              TextView(
                config: TextViewConfig(
                  text: 'Expires ',
                  // 'Expires ${user ?? '—'}',
                  color: AppColors.textSecondary,
                  fontSize: 12.sp,
                  fontFamily: AppFonts.pilate,
                ),
              ),
            ],
          ),
          SizedBox(height: 18.h),
          // Upgrade CTA
          GestureDetector(
            onTap: () => PageRouter.pushNamed(Routes.paymentPlansView),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 13.h),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.accent.withOpacity(0.35)),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Center(
                child: TextView(
                  config: TextViewConfig(
                    text: 'Manage / Upgrade Plan',
                    color: AppColors.accent,
                    fontSize: 13.sp,
                    fontFamily: AppFonts.pilate,
                    fontWeight: FontWeight.w600,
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

class NoSubscriptionCard extends StatelessWidget {
  const NoSubscriptionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.dividerColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(Icons.workspace_premium_outlined,
                    size: 14.sp, color: AppColors.inkLight),
              ),
              SizedBox(width: 10.w),
              TextView(
                config: TextViewConfig(
                  text: 'SUBSCRIPTION',
                  textStyle: GoogleFonts.dmSans(
                    color: AppColors.inkLight,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.grey100,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: TextView(
                  config: TextViewConfig(
                      text: 'Inactive',
                      textStyle: GoogleFonts.dmSans(
                        color: AppColors.inkLight,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                      )),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          TextView(
            config: TextViewConfig(
              text: 'No active plan',
              color: AppColors.ink,
              fontSize: 18.sp,
              fontFamily: AppFonts.pilate,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6.h),
          TextView(
            config: TextViewConfig(
              text:
                  'Subscribe to unlock premium tips,\nfixed odds and exclusive plans.',
              textStyle: GoogleFonts.dmSans(
                color: AppColors.inkLight,
                fontSize: 12.sp,
              ),
            ),
          ),
          SizedBox(height: 18.h),
          // Subscribe CTA
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 9.h),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.accent, AppColors.accentDark],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withAlpha((0.3 * 255).toInt()),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ButtonWidget(
              config: ButtonConfig(
                text: "Subscribe Now →",
                onPressed: () =>
                    {PageRouter.pushNamed(Routes.paymentPlansView)},
                buttonColor: Colors.transparent,
                buttonOutlinedColor: Colors.transparent,
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Menu Section ─────────────────────────────────────────────────────────────

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
      viewModelBuilder: () => locator<ProfileViewmodel>(),
      disposeViewModel: false,
      builder: (context, viewModel, _) {
        final items = [
          // MenuItem(
          //   icon: Icons.notifications_none_rounded,
          //   label: 'Notifications',
          //   onTap: () {},
          // ),
          // MenuItem(
          //   icon: Icons.lock_outline_rounded,
          //   label: 'Change Password',
          //   onTap: () {},
          // ),
          MenuItem(
            icon: Icons.help_outline_rounded,
            label: 'Help & Support',
            onTap: () {
              locator<DashboardViewModel>().setIndex(1);
            },
          ),
          // ThemeMenuItem(
          //   icon:
          //       themeViewModel.isDarkMode ? Icons.dark_mode : Icons.light_mode,
          //   label: 'Theme',
          //   currentTheme: themeViewModel.themeMode,
          //   onThemeChanged: themeViewModel.setThemeMode,
          // ),
          MenuItem(
            icon: Icons.shield_outlined,
            label: 'Privacy Policy',
            onTap: () {},
            isLast: true,
          ),
        ];

        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: AppColors.dividerColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.04 * 225).toInt()),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            children: items,
          ),
        );
      },
    );
  }
}

class MenuItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final Function() onTap;
  final bool isLast;

  const MenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isLast = false,
  });

  @override
  State<MenuItem> createState() => MenuItemState();
}

class MenuItemState extends State<MenuItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        color: Colors.transparent,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 15.h),
              child: Row(
                children: [
                  Container(
                    width: 36.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child:
                        Icon(widget.icon, size: 16.sp, color: AppColors.inkMid),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: TextView(
                      config: TextViewConfig(
                        text: widget.label,
                        color: AppColors.ink,
                        onTap: widget.onTap,
                        fontSize: 14.sp,
                        fontFamily: AppFonts.pilate,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded,
                      size: 18.sp, color: AppColors.inkLight),
                ],
              ),
            ),
            if (!widget.isLast)
              Divider(
                height: 1,
                thickness: 1,
                indent: 68.w,
                endIndent: 18.w,
                color: AppColors.dividerColor,
              ),
          ],
        ),
      ),
    );
  }
}

class ThemeMenuItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final ThemeMode currentTheme;
  final Function(ThemeMode) onThemeChanged;

  const ThemeMenuItem({
    super.key,
    required this.icon,
    required this.label,
    required this.currentTheme,
    required this.onThemeChanged,
  });

  @override
  State<ThemeMenuItem> createState() => ThemeMenuItemState();
}

class ThemeMenuItemState extends State<ThemeMenuItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            color: _pressed ? AppColors.bg : Colors.transparent,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 15.h),
              child: Row(
                children: [
                  Container(
                    width: 36.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child:
                        Icon(widget.icon, size: 16.sp, color: AppColors.inkMid),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: TextView(
                      config: TextViewConfig(
                        text: widget.label,
                        color: AppColors.ink,
                        fontSize: 14.sp,
                        fontFamily: AppFonts.pilate,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  PopupMenuButton<ThemeMode>(
                    onSelected: widget.onThemeChanged,
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: ThemeMode.light,
                        child: Row(
                          children: [
                            const Icon(Icons.light_mode, size: 18),
                            SizedBox(width: 12.w),
                            const Text('Light'),
                            if (widget.currentTheme == ThemeMode.light)
                              SizedBox(width: 12.w),
                            if (widget.currentTheme == ThemeMode.light)
                              const Icon(Icons.check, size: 16),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: ThemeMode.dark,
                        child: Row(
                          children: [
                            const Icon(Icons.dark_mode, size: 18),
                            SizedBox(width: 12.w),
                            const Text('Dark'),
                            if (widget.currentTheme == ThemeMode.dark)
                              SizedBox(width: 12.w),
                            if (widget.currentTheme == ThemeMode.dark)
                              const Icon(Icons.check, size: 16),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: ThemeMode.system,
                        child: Row(
                          children: [
                            const Icon(Icons.settings_brightness, size: 18),
                            SizedBox(width: 12.w),
                            const Text('System'),
                            if (widget.currentTheme == ThemeMode.system)
                              SizedBox(width: 12.w),
                            if (widget.currentTheme == ThemeMode.system)
                              const Icon(Icons.check, size: 16),
                          ],
                        ),
                      ),
                    ],
                    child: Icon(Icons.chevron_right_rounded,
                        size: 18.sp, color: AppColors.inkLight),
                  ),
                ],
              ),
            ),
          ),
        ),
        Divider(
          height: 1,
          thickness: 1,
          indent: 68.w,
          endIndent: 18.w,
          color: AppColors.dividerColor,
        ),
      ],
    );
  }
}

// ─── Logout Button ────────────────────────────────────────────────────────────

class LogoutButton extends StatefulWidget {
  const LogoutButton({super.key, required this.model});
  final ProfileViewmodel model;

  @override
  State<LogoutButton> createState() => LogoutButtonState();
}

class LogoutButtonState extends State<LogoutButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => {
        setState(() => _pressed = false),
        PageRouter.pushReplacement(Routes.loginView)
      },
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            color: AppColors.bgror.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.bgror.withOpacity(0.25)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, size: 16.sp, color: AppColors.bgror),
              SizedBox(width: 8.w),
              TextView(
                config: TextViewConfig(
                  text: 'Log Out',
                  color: AppColors.bgror,
                  fontSize: 14.sp,
                  fontFamily: AppFonts.pilate,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TopBarEditProfile extends StatelessWidget {
  final bool hasChanges;
  const TopBarEditProfile({super.key, required this.hasChanges});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
      child: Row(children: [
        GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Container(
            width: 38.w,
            height: 38.h,
            decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(11.r),
                border: Border.all(color: AppColors.dividerColor)),
            child: Icon(Icons.arrow_back_ios_new_rounded,
                size: 14.sp, color: AppColors.inkMid),
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Text('Edit Profile',
              style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 18.sp,
                  fontFamily: AppFonts.pilate,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3)),
        ),
        AnimatedOpacity(
          opacity: hasChanges ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
            decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: AppColors.accent.withOpacity(0.3))),
            child: Row(children: [
              Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: AppColors.accent, shape: BoxShape.circle)),
              SizedBox(width: 5.w),
              Text('Unsaved',
                  style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 10.sp,
                      fontFamily: AppFonts.pilate,
                      fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
      ]),
    );
  }
}

// ─── Avatar Picker ────────────────────────────────────────────────────────────

class AvatarPicker extends StatelessWidget {
  final String name;
  const AvatarPicker({super.key, required this.name});

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(clipBehavior: Clip.none, children: [
        Container(
          padding: EdgeInsets.all(3.w),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
                colors: [AppColors.accent, AppColors.accentDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
          ),
          child: Container(
            width: 82.w,
            height: 82.w,
            decoration: const BoxDecoration(
                color: AppColors.cardDark, shape: BoxShape.circle),
            child: Center(
              child: Text(_initials,
                  style: TextStyle(
                      color: AppColors.accent,
                      fontSize: 28.sp,
                      fontFamily: AppFonts.pilate,
                      fontWeight: FontWeight.w700)),
            ),
          ),
        ),
        // Positioned(
        //   bottom: 0,
        //   right: 0,
        //   child: GestureDetector(
        //     onTap: () {},
        //     child: Container(
        //       width: 28.w,
        //       height: 28.h,
        //       decoration: BoxDecoration(
        //           color: AppColors.accent,
        //           shape: BoxShape.circle,
        //           border: Border.all(color: AppColors.bg, width: 2)),
        //       child: Icon(Icons.camera_alt_outlined,
        //           size: 13.sp, color: AppColors.ink),
        //     ),
        //   ),
        // ),
      ]),
    );
  }
}

// ─── Section Label ────────────────────────────────────────────────────────────

class SectionLabel extends StatelessWidget {
  final String label;
  const SectionLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
          width: 3.w,
          height: 14.h,
          decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(2.r))),
      SizedBox(width: 8.w),
      Text(label,
          style: TextStyle(
              color: AppColors.ink,
              fontSize: 14.sp,
              fontFamily: AppFonts.pilate,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3)),
    ]);
  }
}

// ─── Field Card ───────────────────────────────────────────────────────────────

class FieldCard extends StatelessWidget {
  final List<Widget> children;
  const FieldCard({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.dividerColor),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, 3))
          ]),
      child: Column(children: children),
    );
  }
}

class FieldDivider extends StatelessWidget {
  const FieldDivider({super.key});

  @override
  Widget build(BuildContext context) => Divider(
      height: 1, thickness: 1, indent: 56.w, color: AppColors.dividerColor);
}

// ─── Input Field ──────────────────────────────────────────────────────────────

class InputField extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final TextInputAction inputAction;
  final ValueChanged<String>? onSubmitted;

  const InputField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.onSubmitted,
  });

  @override
  State<InputField> createState() => InputFieldState();
}

class InputFieldState extends State<InputField> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(
        () => setState(() => _focused = widget.focusNode.hasFocus));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
      decoration: BoxDecoration(
          color: _focused
              ? AppColors.accent.withOpacity(0.03)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16.r)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        // Icon pill
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
              color:
                  _focused ? AppColors.accent.withOpacity(0.12) : AppColors.bg,
              borderRadius: BorderRadius.circular(10.r)),
          child: Icon(widget.icon,
              size: 16.sp,
              color: _focused ? AppColors.accent : AppColors.inkMid),
        ),
        SizedBox(width: 14.w),
        // Label + input
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.label,
                  style: TextStyle(
                      color: _focused ? AppColors.accent : AppColors.inkLight,
                      fontSize: 10.sp,
                      fontFamily: AppFonts.pilate,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4)),
              SizedBox(height: 3.h),
              TextField(
                controller: widget.controller,
                focusNode: widget.focusNode,
                keyboardType: widget.keyboardType,
                textInputAction: widget.inputAction,
                onSubmitted: widget.onSubmitted,
                style: TextStyle(
                    color: AppColors.ink,
                    fontSize: 14.sp,
                    fontFamily: AppFonts.pilate,
                    fontWeight: FontWeight.w500),
                decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    hintText: widget.hint,
                    hintStyle: TextStyle(
                        color: AppColors.inkLight,
                        fontSize: 14.sp,
                        fontFamily: AppFonts.pilate)),
              ),
            ],
          ),
        ),
        // Focus accent bar
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 3.w,
          height: _focused ? 32.h : 0,
          decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(2.r)),
        ),
      ]),
    );
  }
}

// ─── Save Button ──────────────────────────────────────────────────────────────

class SaveButton extends StatefulWidget {
  final bool isSaving;
  final bool hasChanges;
  final VoidCallback? onTap;

  const SaveButton({
    super.key,
    required this.isSaving,
    required this.hasChanges,
    required this.onTap,
  });

  @override
  State<SaveButton> createState() => SaveButtonState();
}

class SaveButtonState extends State<SaveButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.hasChanges && !widget.isSaving;

    return GestureDetector(
      onTapDown: active ? (_) => setState(() => _pressed = true) : null,
      onTapUp: active
          ? (_) {
              setState(() => _pressed = false);
              widget.onTap?.call();
            }
          : null,
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: double.infinity,
          height: 54.h,
          decoration: BoxDecoration(
            gradient: active
                ? const LinearGradient(
                    colors: [AppColors.accent, AppColors.accentDark],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight)
                : null,
            color: active ? null : AppColors.dividerColor,
            borderRadius: BorderRadius.circular(14.r),
            boxShadow: active
                ? [
                    BoxShadow(
                        color: AppColors.accent.withOpacity(0.28),
                        blurRadius: 16,
                        offset: const Offset(0, 6))
                  ]
                : [],
          ),
          child: Center(
            child: widget.isSaving
                ? SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: const CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.ink))
                : Text('Save Changes',
                    style: TextStyle(
                        color: active ? AppColors.ink : AppColors.inkLight,
                        fontSize: 15.sp,
                        fontFamily: AppFonts.pilate,
                        fontWeight: FontWeight.w700)),
          ),
        ),
      ),
    );
  }
}
