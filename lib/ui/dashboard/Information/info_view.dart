import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_content.dart';
import 'package:flutter/material.dart';

class InfoView extends StatelessWidget {
  const InfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return BodyWidget(
      config: BodyConfig(
        showAppBar: false,
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(
                height: 30,
              ),
              const TopBar(),
              const Gap(
                height: 30,
              ),
              TextView(
                  config: TextViewConfig(
                      text: 'Privacy & Content Policy',
                      fontSize: 20,
                      fontFamily: AppFonts.sanfran,
                      color: const Color(0xff939393))),
              const Gap(
                height: 20,
              ),
              TextView(
                  config: TextViewConfig(
                text:
                    'The App doesn’t collect any user personal data as, for example picture or location.',
                fontSize: 16,
                fontFamily: AppFonts.sanfran,
                color: AppColors.black,
              )),
              const Gap(
                height: 18,
              ),
              TextView(
                  config: TextViewConfig(
                text:
                    'Consequently, the app doesn’t share any personal information with any other entity or third parties.',
                fontSize: 16,
                fontFamily: AppFonts.sanfran,
                color: AppColors.black,
              )),
              const Gap(
                height: 18,
              ),
              TextView(
                  config: TextViewConfig(
                text:
                    'Images and Videos entered by the user are sent to the app server in order to be retrieved later by the user himself, and so that the app can offer the functionalities according to it’s description.',
                fontSize: 16,
                fontFamily: AppFonts.sanfran,
                color: AppColors.black,
              )),
              // const Gap(
              //   height: 18,
              // ),
              // TextView(
              //     config: TextViewConfig(
              //   text:
              //       'We allow third-party companies to serve ads and collect certain anonymous information when you visit our app. These companies may use anonymous information such as your Google Advertising ID, your device type and version, browsing activity, location and other technical data relating to your device, in order to provide advertisements.',
              //   fontSize: 16,
              //   fontFamily: AppFonts.sanfran,
              //   color: AppColors.black,
              // )),
            ],
          ),
        ),
      ),
    );
  }
}
