import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/bethelpers/model/forgot_email_model_entity/forgot_email_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

import '../../../Common/Body/BodyWidget.dart';
import '../../../Common/Body/Model/BodyConfig.dart';
import '../../../Common/Button/ButtonWidget.dart';
import '../../../Common/Button/Model/ButtonConfig.dart';
import '../../../Common/EditField/EditFieldView.dart';
import '../../../Common/EditField/Model/EditFieldConfig.dart';
import '../../../Common/Gap.dart';
import '../../../Common/TextView/Models/TextViewConfig.dart';
import '../../../Core/AppUtils/Form_Validator.dart';
import '../../../Core/CoreFolder/app.locator.dart';
import '../../../assets/app_colors.dart';

class ForgotPasswordView extends StatelessWidget {
  ForgotPasswordView({super.key});
  final emailFill = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
        viewModelBuilder: () => locator<AuthViewModel>(),
        disposeViewModel: false,
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              showAppBar: true,
              loading: model.isBusy,
              appBarTitle: "Forgot Password",
              automaticallyImplyLeading: true,
              elevation: 0,
              appbarBackgroundColor: AppColors.white,
              child: Form(
                key: model.emailToken,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                        config: TextViewConfig(
                      text: "Email Address",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    )),
                    const Gap(height: 4),
                    EditFormField(
                      config: EditFieldConfig(
                        height: 49,
                        label: "james.johnson@gmail.com",
                        filledColor: AppColors.joined,
                        controller: emailFill,
                        validator: FieldValidator.validateEmail(),
                      ),
                    ),
                    const Gap(
                      height: 30,
                    ),
                    ButtonWidget(
                        config: ButtonConfig(
                            height: 50,
                            radius: 10.r,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            text: 'Reset Password',
                            loading: model.isLoading ?? false,
                            buttonColor: AppColors.primary,
                            buttonOutlinedColor: AppColors.primary,
                            onPressed: () {
                              if (model.emailToken.currentState!.validate()) {
                                model.forgetPassword(ForgotEmailModelEntity(
                                    email: emailFill.text));
                              }
                            })),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
