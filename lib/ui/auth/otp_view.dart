import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/bethelpers/model/login_model_entity/login_model_entity.dart';
import 'package:betspae/Core/bethelpers/model/validate_email_model_entity/validate_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:stacked/stacked.dart';

import '../../../Common/Button/ButtonWidget.dart';
import '../../../Common/Button/Model/ButtonConfig.dart';
import '../../../Common/Gap.dart';
import '../../../Core/CoreFolder/app.locator.dart';
import '../../../assets/app_colors.dart';

class OtpView extends StatefulWidget {
  const OtpView(
      {super.key,
      required this.emailInput,
      required this.password,});
  final String emailInput, password;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final otpPin = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
      viewModelBuilder: () => locator<AuthViewModel>(),
      disposeViewModel: false,
      builder: (_, model, __) {
        return BodyWidget(
          config: BodyConfig(
              loading: model.isBusy,
              padding: EdgeInsets.symmetric(
                horizontal: 25.w,
              ),
              appbarBackgroundColor: AppColors.white,
              centerTitle: false,
              appBarTitle: "OTP Verification",
              elevation: 0,
              appbarTitleColor: AppColors.black,
              automaticallyImplyLeading: true,
              showAppBar: true,
              child: Form(
                key: model.otpKey,
                child: Column(
                  children: [
                    const Gap(
                      height: 32,
                    ),
                    TextView(
                      config: TextViewConfig(
                        text: "Code has been sent to\n${widget.emailInput}",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.textgreyscale,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const Gap(
                      height: 32,
                    ),
                    PinCodeTextField(
                      keyboardType: TextInputType.number,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      controller: otpPin,
                      length: 5,
                      obscureText: true,
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(8.r),
                        borderWidth: 0,
                        fieldWidth: 50.w,
                        fieldHeight: 50.h,
                        activeFillColor: AppColors.secondaryButton,
                        inactiveColor: AppColors.secondaryButton,
                        inactiveFillColor: AppColors.secondaryButton,
                      ),
                      animationDuration: const Duration(milliseconds: 300),
                      enableActiveFill: true,
                      appContext: context,
                      onChanged: (String value) {},
                    ),
                    const Gap(
                      height: 24,
                    ),
                    TextView(
                      config: TextViewConfig(
                        text: "Haven't received the verification code?",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Gap(
                      height: 8,
                    ),
                    // TextView(
                    //   config: TextViewConfig(
                    //     onTap: () {
                    //       model.resendOtp(ValidateEmailModelEntity(
                    //         token: widget.token,
                    //       ));
                    //     },
                    //     text: "Resend",
                    //     fontSize: 14,
                    //     color: AppColors.primaryButton,
                    //     fontWeight: FontWeight.w600,
                    //   ),
                    // ),
                    const Gap(
                      height: 40,
                    ),
                    ButtonWidget(
                        config: ButtonConfig(
                      text: "Verify",
                      onPressed: () {
                        if (model.otpKey.currentState!.validate()) {
                          model.validateToken(
                              ValidateEmailModelEntity(token: otpPin.text),
                              LoginModelEntity(
                                  email: widget.emailInput,
                                  password: widget.password));
                        }
                      },
                      buttonColor: AppColors.primary,
                      buttonOutlinedColor: AppColors.primary,
                      height: 60,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    )),
                  ],
                ),
              )),
        );
      },
    );
  }
}
