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
import 'package:betspae/Core/bethelpers/model/login_model_entity/login_model_entity.dart';
import 'package:betspae/Core/bethelpers/viewmodel/auth_viewmodel.dart';
import 'package:betspae/Core/router/page_router.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/assets/app_fonts.dart';
import 'package:betspae/ui/auth/forgot_password.dart';
import 'package:betspae/ui/auth/loginview.form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';

@FormView(fields: [
  FormTextField(name: 'email'),
  FormTextField(name: 'password'),
])
class LoginView extends StatelessWidget with $LoginView {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
        viewModelBuilder: () => locator<AuthViewModel>(),
        onViewModelReady: (model) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            emailFocusNode.requestFocus();
          });
        },
        disposeViewModel: false,
        onDispose: (viewModel) => disposeForm(),
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              loading: model.isBusy,
              appbarBackgroundColor: AppColors.white,
              centerTitle: false,
              elevation: 0,
              appbarTitleColor: AppColors.black,
              automaticallyImplyLeading: false,
              showAppBar: true,
              child: Form(
                key: model.loginKey,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextView(
                                config: TextViewConfig(
                                  text: "Welcome Back",
                                  fontSize: 20,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Gap(
                              height: 36,
                            ),
                            EditFormField(
                                config: EditFieldConfig(
                              label: 'johndoe@mail.com',
                              title: "Email address",
                              focusNode: emailFocusNode,
                              controller: emailController,
                              filled: true,
                              validator: FieldValidator.validateEmail(),
                              labelStyle: TextStyle(
                                  fontSize: 13.sp, fontWeight: FontWeight.w500),
                            )),
                            const Gap(height: 20),
                            EditFormField(
                                config: EditFieldConfig(
                              label: 'Your password',
                              controller: passwordController,
                              focusNode: passwordFocusNode,
                              title: "Password",
                              validator: FieldValidator.validatePassword(
                                  passwordController),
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
                              filled: true,
                              obscureText: model.passwordVisibility,
                              labelStyle: TextStyle(
                                  fontSize: 13.sp, fontWeight: FontWeight.w500),
                            )),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Wrap(children: [
                                TextView(
                                    config: TextViewConfig(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ForgotPasswordView()));
                                  },
                                  text: "Forgot Password?",
                                  lineHeight: 2.1,
                                  color: AppColors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                )),
                                TextView(
                                    config: TextViewConfig(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                ForgotPasswordView()));
                                  },
                                  text: " Reset Password",
                                  lineHeight: 2.1,
                                  color: AppColors.primary,
                                  fontFamily: AppFonts.sanfran,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                )),
                              ]),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ButtonWidget(
                        config: ButtonConfig(
                      text: "Login",
                      onPressed: () {
                        if (model.loginKey.currentState!.validate()) {
                          passwordFocusNode.unfocus();
                          model.loginUser(
                              LoginModelEntity(
                                email: emailController.text,
                                password: passwordController.text,
                              ),
                              context);
                        }
                      },
                      textColor: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 45,
                      buttonColor: AppColors.primary,
                      buttonOutlinedColor: AppColors.primary,
                    )),
                    const Gap(
                      height: 14,
                    ),
                    InkWell(
                      onTap: () async {
                        // PageRouter.pop();
                        PageRouter.pushNamed(Routes.signupview);
                      },
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: "Are you a new user",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16.sp,
                              color: AppColors.black,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: " Create Account",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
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
