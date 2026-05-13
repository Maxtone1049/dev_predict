import 'dart:async';

import 'package:betspae/Common/Image/ImageView.dart';
import 'package:betspae/Common/Image/Model/ImageConfig.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_image.dart';
import 'package:flutter/material.dart';

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  @override
  void initState() {
    super.initState();
    timer();
  }

  route() {
    PageRouter.pushReplacement(Routes.loginView);
  }

  timer() async {
    var duration = const Duration(seconds: 6);
    return Timer(duration, route);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints.expand(),
      decoration: const BoxDecoration(
          color: AppColors.primary,
          image: DecorationImage(
            image: AssetImage('assets/images/lion.png'),
            fit: BoxFit.cover,
            alignment: Alignment.bottomCenter,
          )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ImageView(
            imageConfig: ImageConfig(
              imageURL: AppImage.logo,
              imageType: ImageType.asset,
            ),
          )
        ],
      ),
    );
  }
}
