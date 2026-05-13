import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/Image/ImageView.dart';
import 'package:betspae/Common/Image/Model/ImageConfig.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCaller extends StatelessWidget {
  const CustomCaller({
    super.key,
    required this.tap,
    required this.image,
    required this.caption,
  });
  final Function() tap;
  final String image, caption;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: tap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 32.5.w, vertical: 26.75.h),
        decoration: BoxDecoration(
          color: AppColors.cho,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            ImageView(
              imageConfig: ImageConfig(
                imageURL: image,
                imageType: caption.contains('Subscription') &&
                        caption.contains('Whats')
                    ? ImageType.asset
                    : ImageType.svg,
                height: 30,
                width: 30,
              ),
            ),
            const Gap(width: 17),
            Expanded(
              child: TextView(
                config: TextViewConfig(
                    text: caption,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xff939393)),
              ),
            ),
            ImageView(
              imageConfig: ImageConfig(
                  imageURL: AppImage.right,
                  imageType: ImageType.svg,
                  height: 24.h,
                  width: 24.w),
            ),
          ],
        ),
      ),
    );
  }
}
