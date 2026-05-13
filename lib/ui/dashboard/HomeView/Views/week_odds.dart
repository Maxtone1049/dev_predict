import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

class WeeklyOddsView extends StatelessWidget {
  const WeeklyOddsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        // onDispose: (model) => model.dispose(),
        onViewModelReady: (viewModel) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            // await viewModel.tipPaidVersion(context);
            viewModel.userSubStatus();
          });
        },
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              loading: model.isBusy,
              showAppBar: true,
              appbarBackgroundColor: AppColors.white,
              automaticallyImplyLeading: true,
              backgroundColor: AppColors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TopBar(),
                    const Gap(
                      height: 30,
                    ),
                    TextView(
                      config: TextViewConfig(
                          text: 'Weekly fixed odds',
                          fontSize: 16,
                          fontFamily: AppFonts.pilate,
                          color: AppColors.primary),
                    ),
                    const Gap(
                      height: 20,
                    ),
                    if (model.isBusy)
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      )
                    else if (model.getSubStatus?.isPremium != true)
                      Center(
                          child: Column(
                        children: [
                          TextView(
                            config: TextViewConfig(
                              text:
                                  "You don't have access to this Games, Kindly Subscribe to access",
                              textAlign: TextAlign.center,
                              fontSize: 16,
                              color: AppColors.primary,
                            ),
                          ),
                          const Gap(height: 20),
                          Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(vertical: 9.h),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.accent,
                                  AppColors.accentDark
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(12.r),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.accent
                                      .withAlpha((0.25 * 225).toInt()),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: ButtonWidget(
                              config: ButtonConfig(
                                text: "Subscribe Now →",
                                onPressed: () => {
                                  PageRouter.pushNamed(Routes.paymentPlansView)
                                },
                                buttonColor: Colors.transparent,
                                buttonOutlinedColor: Colors.transparent,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ))
                    else
                      ...?model.getPaidTips?.betTips?.data?.map(
                        (e) => Align(
                          alignment: Alignment.center,
                          child: Container(
                            margin: EdgeInsets.only(bottom: 21.h),
                            padding: EdgeInsets.symmetric(
                              horizontal: 19.w,
                              vertical: 19.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.cho,
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                        text: "League Name",
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      )),
                                    ),
                                    Expanded(
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: e.leagueName.toString())),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Kick Off Time",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.kickoffTime.toString())),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Date",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.date.toString())),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Away Team",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.awayTeam.toString())),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Home Team",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.homeTeam.toString())),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Tip",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.tip.toString())),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextView(
                                        config: TextViewConfig(
                                      text: "Odd",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.odd.toString())),
                                  ],
                                ),
                                const Gap(
                                  height: 8,
                                ),
                                TextView(
                                    config: TextViewConfig(
                                        text: 'weekly fixed odds',
                                        fontSize: 16,
                                        fontFamily: AppFonts.pilate,
                                        color: const Color(0xff939393))),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
