import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return BodyWidget(
        config: BodyConfig(
      childPadding: EdgeInsets.zero,
      backgroundColor: Colors.white,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage('assets/images/lion.png'),
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            )),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/appicon.png'),
            const SizedBox(height: 20),
            TextView(
              config: TextViewConfig(
                text: "Welcome to DevPredictions",
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            TextView(
              config: TextViewConfig(
                text: "AI powered sports predictions at your fingertips",
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
            const Gap(
              height: 90,
            ),
            ButtonWidget(
              config: ButtonConfig(
                text: "Get Started",
                onPressed: () {
                  PageRouter.pushNamed(Routes.loginView);
                },
                textColor: Colors.white,
                fontSize: 16,
                buttonColor: AppColors.primary,
                height: 50,
                fontWeight: FontWeight.w600,
                radius: 8.r,
              ),
            )
          ],
        ),
      ),
    ));
  }
}
