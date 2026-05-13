import 'package:betspae/Common/EditField/EditFieldView.dart';
import 'package:betspae/Common/EditField/Model/EditFieldConfig.dart';
import 'package:betspae/Core/bethelpers/model/reset_password_model_entity/reset_password_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

import '../../../Common/Body/BodyWidget.dart';
import '../../../Common/Body/Model/BodyConfig.dart';
import '../../../Common/Button/ButtonWidget.dart';
import '../../../Common/Button/Model/ButtonConfig.dart';
import '../../../Common/Gap.dart';
import '../../../Common/TextView/Models/TextViewConfig.dart';
import '../../../Common/TextView/TextView.dart';
import '../../../Core/AppUtils/Form_Validator.dart';
import '../../../Core/CoreFolder/app.locator.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key, required this.email});
  final String email;

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final password = TextEditingController();
  final confpassword = TextEditingController();
  final token = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
        disposeViewModel: false,
        viewModelBuilder: () => locator<AuthViewModel>(),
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
                key: model.resetPass,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                        config: TextViewConfig(
                      text: "Enter OTP",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    )),
                    const Gap(height: 4),
                    EditFormField(
                      config: EditFieldConfig(
                        height: 49,
                        label: "OTP Code",
                        filledColor: AppColors.joined,
                        controller: token,
                        maxLength: 4,
                        keyboardType: TextInputType.number,
                        showMaxLengthCounter: true,
                        validator: FieldValidator.validateString(),
                      ),
                    ),
                    const Gap(
                      height: 16,
                    ),
                    TextView(
                        config: TextViewConfig(
                      text: "Enter Password",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    )),
                    const Gap(height: 4),
                    EditFormField(
                      config: EditFieldConfig(
                        height: 49,
                        label: "*************",
                        filledColor: AppColors.joined,
                        controller: password,
                        validator: FieldValidator.validatePass(),
                      ),
                    ),
                    const Gap(
                      height: 16,
                    ),
                    TextView(
                        config: TextViewConfig(
                      text: "Confirm Password",
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    )),
                    const Gap(height: 4),
                    EditFormField(
                      config: EditFieldConfig(
                        height: 49,
                        label: "*************",
                        filledColor: AppColors.joined,
                        controller: confpassword,
                        validator: FieldValidator.validatePassword(password),
                      ),
                    ),
                    const Gap(
                      height: 30,
                    ),
                    ButtonWidget(
                        config: ButtonConfig(
                      loading: model.isLoading ?? false,
                      height: 60,
                      radius: 10.r,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      text: "Change",
                      onPressed: () {
                        if (model.resetPass.currentState!.validate()) {
                          model.resetPassword(ResetPasswordModelEntity(
                              email: widget.email,
                              password: password.text,
                              passwordConfirmation: confpassword.text,
                              token: token.text));
                        }
                      },
                    )),
                  ],
                ),
              ),
            ),
          );
        });
  }
}
