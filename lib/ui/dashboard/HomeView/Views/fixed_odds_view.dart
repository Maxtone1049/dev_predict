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

class FixedOddsView extends StatelessWidget {
  const FixedOddsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        onViewModelReady: (viewModel) {
          WidgetsBinding.instance.addPostFrameCallback(
              (_) async => await viewModel.tipFreeTicket(context));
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
                            text: 'Results',
                            fontSize: 16,
                            fontFamily: AppFonts.pilate,
                            color: const Color(0xff939393))),
                    const Gap(
                      height: 20,
                    ),
                    if (model.isBusy)
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      )
                    else
                      ...?model.getFreeTips?.map(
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
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.league.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Kick Off Time",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.startTime.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Date",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.createdAt.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Home Team",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.homeTeam.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Away Team",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.awayTeam.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Tip",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.prediction.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Odd",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.odds.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: TextView(
                                          config: TextViewConfig(
                                              text: "Remarks",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w900,
                                              color: AppColors.primary)),
                                    ),
                                    Expanded(
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: TextView(
                                            config: TextViewConfig(
                                                textAlign: TextAlign.right,
                                                text: e.sport.toString(),
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primary)),
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(
                                  height: 8,
                                ),
                                TextView(
                                    config: TextViewConfig(
                                  text: 'Results',
                                  fontSize: 16,
                                  fontFamily: AppFonts.pilate,
                                  color: AppColors.primary,
                                )),
                              ],
                            ),
                          ),
                        ),
                      ),

                    // ...?model.getFreeTips?.map(
                    //   (e) => Align(
                    //     alignment: Alignment.center,
                    //     child: Container(
                    //       margin: EdgeInsets.only(bottom: 21.h),
                    //       padding: EdgeInsets.symmetric(
                    //         horizontal: 19.w,
                    //         vertical: 19.h,
                    //       ),
                    //       decoration: BoxDecoration(
                    //         color: AppColors.cho,
                    //         borderRadius: BorderRadius.circular(14.r),
                    //       ),
                    //       child: Column(
                    //         children: [
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Expanded(
                    //                 flex: 1,
                    //                 child: TextView(
                    //                     config: TextViewConfig(
                    //                   text: "League Name",
                    //                   fontSize: 16,
                    //                   fontWeight: FontWeight.w800,
                    //                   fontFamily: AppFonts.sanfran,
                    //                 )),
                    //               ),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.leagueName.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Gap(height: 20),
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Expanded(
                    //                 flex: 1,
                    //                 child: TextView(
                    //                     config: TextViewConfig(
                    //                   text: "Kick Off Time",
                    //                   fontSize: 16,
                    //                   fontWeight: FontWeight.w800,
                    //                   fontFamily: AppFonts.sanfran,
                    //                 )),
                    //               ),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.kickoffTime.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Gap(height: 20),
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Expanded(
                    //                 flex: 1,
                    //                 child: TextView(
                    //                     config: TextViewConfig(
                    //                   text: "Date",
                    //                   fontSize: 16,
                    //                   fontWeight: FontWeight.w800,
                    //                   fontFamily: AppFonts.sanfran,
                    //                 )),
                    //               ),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.date.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Gap(height: 20),
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Expanded(
                    //                 flex: 1,
                    //                 child: TextView(
                    //                     config: TextViewConfig(
                    //                   text: "Home Team",
                    //                   fontSize: 16,
                    //                   fontWeight: FontWeight.w800,
                    //                   fontFamily: AppFonts.sanfran,
                    //                 )),
                    //               ),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.homeTeam.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Gap(height: 20),
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               TextView(
                    //                   config: TextViewConfig(
                    //                 text: "Away Team",
                    //                 fontSize: 16,
                    //                 fontWeight: FontWeight.w800,
                    //                 fontFamily: AppFonts.sanfran,
                    //               )),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.awayTeam.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           e.results != null
                    //               ? const Gap(height: 20)
                    //               : Container(),
                    //           e.results != null
                    //               ? Row(
                    //                   mainAxisAlignment:
                    //                       MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     TextView(
                    //                         config: TextViewConfig(
                    //                       text: "Tip",
                    //                       fontSize: 16,
                    //                       fontWeight: FontWeight.w800,
                    //                       fontFamily: AppFonts.sanfran,
                    //                     )),
                    //                     Expanded(
                    //                       child: Align(
                    //                         alignment: Alignment.centerRight,
                    //                         child: TextView(
                    //                             config: TextViewConfig(
                    //                           textAlign: TextAlign.right,
                    //                           text: e.tip.toString(),
                    //                           fontWeight: FontWeight.w700,
                    //                           fontFamily: AppFonts.sanfran,
                    //                         )),
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 )
                    //               : const SizedBox.shrink(),
                    //           e.results != null
                    //               ? const Gap(height: 20)
                    //               : const SizedBox.shrink(),
                    //           e.results != null
                    //               ? Row(
                    //                   mainAxisAlignment:
                    //                       MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     TextView(
                    //                         config: TextViewConfig(
                    //                       text: "Remark",
                    //                       fontSize: 16,
                    //                       fontWeight: FontWeight.w800,
                    //                       fontFamily: AppFonts.sanfran,
                    //                     )),
                    //                     Expanded(
                    //                       child: Align(
                    //                         alignment: Alignment.centerRight,
                    //                         child: TextView(
                    //                             config: TextViewConfig(
                    //                           textAlign: TextAlign.right,
                    //                           text: e.remark.toString(),
                    //                           fontWeight: FontWeight.w700,
                    //                           fontFamily: AppFonts.sanfran,
                    //                         )),
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 )
                    //               : const SizedBox.shrink(),
                    //           e.results != null
                    //               ? const Gap(height: 20)
                    //               : const SizedBox.shrink(),
                    //           e.results != null
                    //               ? Row(
                    //                   mainAxisAlignment:
                    //                       MainAxisAlignment.spaceBetween,
                    //                   children: [
                    //                     TextView(
                    //                         config: TextViewConfig(
                    //                       text: "Results",
                    //                       fontSize: 16,
                    //                       fontWeight: FontWeight.w800,
                    //                       fontFamily: AppFonts.sanfran,
                    //                     )),
                    //                     Expanded(
                    //                       child: Align(
                    //                         alignment: Alignment.centerRight,
                    //                         child: TextView(
                    //                             config: TextViewConfig(
                    //                           textAlign: TextAlign.right,
                    //                           text: e.results.toString(),
                    //                           fontSize: 14,
                    //                           fontWeight: FontWeight.w600,
                    //                           fontFamily: AppFonts.sanfran,
                    //                           color: e.results
                    //                                   .toString()
                    //                                   .contains('won')
                    //                               ? AppColors.success500
                    //                               : AppColors.error,
                    //                         )),
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 )
                    //               : const SizedBox.shrink(),
                    //           const Gap(height: 20),
                    //           Row(
                    //             mainAxisAlignment:
                    //                 MainAxisAlignment.spaceBetween,
                    //             children: [
                    //               Expanded(
                    //                 flex: 1,
                    //                 child: TextView(
                    //                     config: TextViewConfig(
                    //                   text: "Odd",
                    //                   fontSize: 16,
                    //                   fontWeight: FontWeight.w800,
                    //                   fontFamily: AppFonts.sanfran,
                    //                 )),
                    //               ),
                    //               Expanded(
                    //                 child: Align(
                    //                   alignment: Alignment.centerRight,
                    //                   child: TextView(
                    //                       config: TextViewConfig(
                    //                     textAlign: TextAlign.right,
                    //                     text: e.odd.toString(),
                    //                     fontWeight: FontWeight.w700,
                    //                     fontFamily: AppFonts.sanfran,
                    //                   )),
                    //                 ),
                    //               ),
                    //             ],
                    //           ),
                    //           const Gap(
                    //             height: 8,
                    //           ),
                    //           TextView(
                    //               config: TextViewConfig(
                    //                   text: 'Results',
                    //                   fontSize: 16,
                    //                   fontFamily: AppFonts.pilate,
                    //                   color: const Color(0xff939393))),
                    //         ],
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
