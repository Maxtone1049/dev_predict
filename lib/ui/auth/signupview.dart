import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Common/EditField/EditFieldView.dart';
import 'package:betspae/Common/EditField/Model/EditFieldConfig.dart';
import 'package:betspae/Common/Gap.dart';
import 'package:betspae/Common/TextView/Models/TextViewConfig.dart';
import 'package:betspae/Common/TextView/TextView.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/CoreFolder/app.router.dart';
import 'package:betspae/Core/apputils/Form_Validator.dart';
import 'package:betspae/Core/bethelpers/model/register_model_entity/register_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/auth/signupview.form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';

@FormView(fields: [
  FormTextField(name: 'fullname'),
  FormTextField(name: 'email'),
  FormTextField(name: 'phoneNumber'),
  FormTextField(name: 'password'),
  FormTextField(name: 'confirmpassword'),
])
class Signupview extends StatelessWidget with $Signupview {
  const Signupview({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
        viewModelBuilder: () => locator<AuthViewModel>(),
        disposeViewModel: false,
        onDispose: (viewModel) => disposeForm(),
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              loading: model.isBusy,
              appbarBackgroundColor: AppColors.white,
              backgroundColor: AppColors.white,
              centerTitle: false,
              elevation: 0,
              automaticallyImplyLeading: true,
              showAppBar: true,
              child: Form(
                key: model.formKey,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        config: TextViewConfig(
                          text: "Register",
                          fontSize: 20.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Gap(
                        height: 22,
                      ),
                      TextView(
                        config: TextViewConfig(
                          text: "Create your account in few seconds",
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textgreyscale,
                        ),
                      ),
                      const Gap(height: 25),
                      EditFormField(
                        config: EditFieldConfig(
                          filled: true,
                          // filledColor: AppColors.secondaryButton,
                          title: 'Full Name',
                          controller: fullnameController,
                          validator: FieldValidator.validateName(),
                          label: 'Billy Emmanuel',
                          labelStyle: TextStyle(
                            fontSize: 13.sp,
                            fontFamily: AppFonts.sanfran,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textgreyscale,
                          ),
                        ),
                      ),
                      const Gap(
                        height: 20,
                      ),
                      EditFormField(
                        config: EditFieldConfig(
                          filled: true,
                          // filledColor: AppColors.secondaryButton,
                          title: 'Email address',
                          controller: emailController,
                          label: 'johndoe@mail.com',
                          validator: FieldValidator.validateEmail(),
                          labelStyle: TextStyle(
                            fontSize: 13.sp,
                            fontFamily: AppFonts.sanfran,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textgreyscale,
                          ),
                        ),
                      ),
                      const Gap(
                        height: 20,
                      ),
                      EditFormField(
                        config: EditFieldConfig(
                          filled: true,
                          // filledColor: AppColors.secondaryButton,
                          title: 'Phone Number',
                          controller: phoneNumberController,
                          keyboardType: TextInputType.number,
                          // validator: FieldValidator.validatePhone(),
                          label: '+1225445599889987',
                          labelStyle: TextStyle(
                            fontSize: 13.sp,
                            fontFamily: AppFonts.sanfran,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textgreyscale,
                          ),
                        ),
                      ),
                      const Gap(
                        height: 20,
                      ),
                      EditFormField(
                        config: EditFieldConfig(
                          filled: true,
                          // filledColor: AppColors.secondaryButton,
                          title: 'Password',
                          controller: passwordController,
                          label: 'your password',
                          suffixIconWidget: InkWell(
                            onTap: () => model.togglePasswordVisibility(),
                            child: Icon(
                              !model.passwordVisibility
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.black,
                              size: 24,
                            ),
                          ),
                          validator: FieldValidator.validatePassword(
                              passwordController),
                          obscureText: model.passwordVisibility,
                          labelStyle: TextStyle(
                            fontSize: 13.sp,
                            fontFamily: AppFonts.sanfran,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textgreyscale,
                          ),
                        ),
                      ),
                      const Gap(
                        height: 20,
                      ),
                      EditFormField(
                        config: EditFieldConfig(
                          filled: true,
                          obscureText: model.confirmPasswordVisibility,
                          // filledColor: AppColors.secondaryButton,
                          title: 'Confirm Password',
                          controller: confirmpasswordController,
                          validator: FieldValidator.validateDiffChange(
                              passwordController),
                          label: 'Your password',
                          labelStyle: TextStyle(
                            fontSize: 13.sp,
                            fontFamily: AppFonts.sanfran,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textgreyscale,
                          ),
                          suffixIconWidget: InkWell(
                            onTap: () =>
                                model.toggleConfirmPasswordVisibility(),
                            child: Icon(
                              size: 24,
                              !model.confirmPasswordVisibility
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ),
                      const Gap(
                        height: 30,
                      ),
                      ButtonWidget(
                          config: ButtonConfig(
                        text: "Create your Free Account",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        onPressed: () {
                          if (model.formKey.currentState!.validate()) {
                            passwordFocusNode.unfocus();
                            model.signUpUser(
                                RegisterModelEntity(
                                  email: emailController.text,
                                  name: fullnameController.text,
                                  phoneNumber: phoneNumberController.text,
                                  password: passwordController.text,
                                
                                ),
                                context);
                          }
                        },
                        buttonOutlinedColor: AppColors.primary,
                        buttonColor: AppColors.primary,
                        height: 51,
                      )),
                      const Gap(
                        height: 8,
                      ),
                      Center(
                          child: TextView(
                              config: TextViewConfig(
                                  text: "Login to your existing account",
                                  fontSize: 14,
                                  fontFamily: AppFonts.sanfran,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.black,
                                  onTap: () {
                                    // PageRouter.pop();
                                    PageRouter.pushNamed(Routes.loginView);
                                  })))
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }
}
