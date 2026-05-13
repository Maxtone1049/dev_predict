import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Core/AppUtils/app_helpers.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_content.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/assets/app_image.dart';
import 'package:betspae/ui/dashboard/widget/custombutton.dart';
import 'package:flutter/material.dart';

class ContactView extends StatelessWidget {
  const ContactView({super.key});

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
                  text: "Connect with Us",
                  fontSize: 16,
                  fontFamily: AppFonts.pilate,
                ),
              ),
              const Gap(height: 32),
              CustomCaller(
                image: AppImage.email,
                caption: "Email",
                tap: () {
                  var uri = "mailto:support@devpredict.sport";
                  AppHelpers.launchURL(Uri.parse(uri),
                      mode: LaunchMode.externalApplication);
                },
              ),
              const Gap(height: 13),
              // CustomCaller(
              //   image: AppImage.telegram,
              //   caption: "Telegram",
              //   tap: () {
              //     var uri = "https://t.me/+GmwL6jy5UqYxYWE0";
              //     AppHelpers.launchURL(Uri.parse(uri),
              //         mode: LaunchMode.inAppBrowserView);
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
