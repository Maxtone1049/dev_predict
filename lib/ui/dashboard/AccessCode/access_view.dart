import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/Image/ImageView.dart';
import 'package:betspae/Common/Image/Model/ImageConfig.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/assets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccessCode extends StatelessWidget {
  const AccessCode({super.key});

  @override
  Widget build(BuildContext context) {
    return BodyWidget(
      config: BodyConfig(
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ImageView(
                    imageConfig: ImageConfig(
                      imageURL: AppImage.logoblack,
                      imageType: ImageType.asset,
                    ),
                  ),
                  ImageView(
                      imageConfig: ImageConfig(
                    imageURL: AppImage.notify,
                    imageType: ImageType.svg,
                  )),
                ],
              ),
              const Gap(
                height: 30,
              ),
              TextView(
                  config: TextViewConfig(
                      text: 'Combo VIP Tickets',
                      fontSize: 16,
                      fontFamily: AppFonts.pilate,
                      color: const Color(0xff939393))),
              const Gap(
                height: 20,
              ),
              Align(
                alignment: Alignment.center,
                child: Container(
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
                      ImageView(
                        imageConfig: ImageConfig(
                          imageURL: AppImage.ticket,
                          imageType: ImageType.asset,
                          width: 247,
                          height: 286,
                        ),
                      ),
                      const Gap(
                        height: 8,
                      ),
                      TextView(
                          config: TextViewConfig(
                              text: 'Combo VIP Tickets',
                              fontSize: 16,
                              fontFamily: AppFonts.pilate,
                              color: const Color(0xff939393))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
