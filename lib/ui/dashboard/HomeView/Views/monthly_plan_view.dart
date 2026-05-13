import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

class MonthlyPlanView extends StatelessWidget {
  const MonthlyPlanView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        // onDispose: (model) => model.dispose(),
        onViewModelReady: (viewModel) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) async => await viewModel.tipPaidVersion(context));
        },
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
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
                            text: 'Monthly Masters’ Plan',
                            fontSize: 16,
                            fontFamily: AppFonts.pilate,
                            color: const Color(0xff939393))),
                    const Gap(
                      height: 20,
                    ),
                    if (model.isBusy)
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.black,
                        ),
                      )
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
                                    TextView(
                                        config: TextViewConfig(
                                      text: "League Name",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    )),
                                    TextView(
                                        config: TextViewConfig(
                                            text: e.leagueName.toString())),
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
