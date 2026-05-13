import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Common/EditField/EditFieldView.dart';
import 'package:betspae/Common/EditField/Model/EditFieldConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/apputils/Form_Validator.dart';
import 'package:betspae/Core/bethelpers/model/validate_code_model_entity/validate_code_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stacked/stacked.dart';

// ignore: must_be_immutable
class CodeCheckDialog extends StatelessWidget {
  CodeCheckDialog({super.key, required this.whatFor});
  final String whatFor;
  var code = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        onViewModelReady: (model) {},
        builder: (_, model, __) {
          return AlertDialog(
            insetPadding: EdgeInsets.zero,
            contentPadding: EdgeInsets.symmetric(horizontal: 2.w),
            backgroundColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                10,
              ),
            ),
            content: Form(
              key: model.codeKey,
              child: Container(
                width: 350.w,
                height: 300.h,
                padding: EdgeInsets.symmetric(
                  vertical: 22.h,
                  horizontal: 20.w,
                ),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(
                    16.0,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          CupertinoIcons.clear_circled_solid,
                          size: 32,
                          color: AppColors.grey400,
                        ),
                      ),
                    ),
                    TextView(
                      config: TextViewConfig(
                        text: "Access Code",
                        fontFamily: AppFonts.pilate,
                        fontSize: 16,
                        color: AppColors.black,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Gap(
                      height: 22.95,
                    ),
                    EditFormField(
                      config: EditFieldConfig(
                        label: 'Code',
                        controller: code,
                        validator: FieldValidator.validateString(),
                        focusedColorBorder: Colors.transparent,
                        filled: true,
                        labelStyle: GoogleFonts.raleway(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.grey500,
                        ),
                        filledColor: AppColors.grey50,
                      ),
                    ),
                    TextView(
                      config: TextViewConfig(
                        text: "** Contact Admin for code",
                        fontFamily: AppFonts.sanfran,
                        fontSize: 14,
                        color: AppColors.error,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Gap(
                      height: 23,
                    ),
                    ButtonWidget(
                      config: ButtonConfig(
                        text: "Confirm Code",
                        onPressed: () {
                          if (model.codeKey.currentState!.validate()) {
                            model.codeCheck(
                                ValidateCodeModelEntity(
                                  code: code.text,
                                ),
                                context,
                                whatFor);
                            // PageRouter.pop();
                          }
                        },
                        loading: model.isLoading ?? false,
                        fontSize: 14,
                        textColor: AppColors.white,
                        height: 53,
                        buttonColor: AppColors.primary,
                        buttonOutlinedColor: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }
}
