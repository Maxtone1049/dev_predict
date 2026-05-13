import 'package:animations/animations.dart';
import 'package:betspae/Common/Image/ImageView.dart';
import 'package:betspae/Common/Image/Model/ImageConfig.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/Contact/contact_view.dart';
import 'package:betspae/ui/dashboard/HomeView/homeview.dart';
import 'package:betspae/ui/dashboard/Information/info_view.dart';
import 'package:betspae/ui/dashboard/Profile/profile_view.dart';
import 'package:betspae/ui/dashboard/dashboard_viewModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<DashboardViewModel>.reactive(
      viewModelBuilder: () => DashboardViewModel(),
      onViewModelReady: (viewModel) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          viewModel.setIndex(0);
          // initializeTimer();
        });
      },
      builder: (_, viewModel, __) {
        List<String> navbarPageTitles = ['home', 'info', 'share', 'profile'];
        Widget navbarItem(int index) {
          String pageToLowercase = navbarPageTitles[index].toLowerCase();
          return InkWell(
            onTap: () {
              if (!(index == viewModel.currentIndex)) {
                viewModel.setIndex(index);
              }
            },
            child: index == viewModel.currentIndex
                ? ImageView(
                    imageConfig: ImageConfig(
                        height: 22,
                        imageURL: 'assets/svgs/$pageToLowercase-filled.svg',
                        color: pageToLowercase != 'profile'
                            ? null
                            : AppColors.white),
                  )
                : ImageView(
                    imageConfig: ImageConfig(
                      height: 22,
                      imageURL: 'assets/svgs/$pageToLowercase.svg',
                      color: pageToLowercase != 'profile'
                          ? null
                          : AppColors.white.withAlpha(
                              (0.40 * 225).toInt(),
                            ),
                    ),
                  ),
          );
        }

        return Scaffold(
          body: Stack(
            children: [
              PageTransitionSwitcher(
                transitionBuilder:
                    (child, primaryAnimation, secondaryAnimation) =>
                        FadeTransition(
                  opacity: primaryAnimation,
                  child: child,
                ),
                child: Container(
                  key: ValueKey<int>(viewModel.currentIndex),
                  child: _getViewForIndex(viewModel.currentIndex),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 65.h,
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  margin: EdgeInsets.only(
                    bottom: 5.h,
                    left: 10.w,
                    right: 10.w,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      navbarItem(0),
                      navbarItem(1),
                      navbarItem(2),
                      navbarItem(3),
                      // navbarItem(4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  _getViewForIndex(int index) {
    switch (index) {
      case 0:
        return const HomeView();
      case 1:
        return const InfoView();
      case 2:
        return const ContactView();
      case 3:
        return const ProfileView();
    }
    return const Scaffold();
  }
}
