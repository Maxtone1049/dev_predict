// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedFormGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs, constant_identifier_names, non_constant_identifier_names,unnecessary_this

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

const bool _autoTextFieldValidation = true;

const String FullnameValueKey = 'fullname';
const String EmailValueKey = 'email';
const String PhoneNumberValueKey = 'phoneNumber';
const String PasswordValueKey = 'password';
const String ConfirmpasswordValueKey = 'confirmpassword';

final Map<String, TextEditingController> _SignupviewTextEditingControllers = {};

final Map<String, FocusNode> _SignupviewFocusNodes = {};

final Map<String, String? Function(String?)?> _SignupviewTextValidations = {
  FullnameValueKey: null,
  EmailValueKey: null,
  PhoneNumberValueKey: null,
  PasswordValueKey: null,
  ConfirmpasswordValueKey: null,
};

mixin $Signupview {
  TextEditingController get fullnameController =>
      _getFormTextEditingController(FullnameValueKey);
  TextEditingController get emailController =>
      _getFormTextEditingController(EmailValueKey);
  TextEditingController get phoneNumberController =>
      _getFormTextEditingController(PhoneNumberValueKey);
  TextEditingController get passwordController =>
      _getFormTextEditingController(PasswordValueKey);
  TextEditingController get confirmpasswordController =>
      _getFormTextEditingController(ConfirmpasswordValueKey);

  FocusNode get fullnameFocusNode => _getFormFocusNode(FullnameValueKey);
  FocusNode get emailFocusNode => _getFormFocusNode(EmailValueKey);
  FocusNode get phoneNumberFocusNode => _getFormFocusNode(PhoneNumberValueKey);
  FocusNode get passwordFocusNode => _getFormFocusNode(PasswordValueKey);
  FocusNode get confirmpasswordFocusNode =>
      _getFormFocusNode(ConfirmpasswordValueKey);

  TextEditingController _getFormTextEditingController(
    String key, {
    String? initialValue,
  }) {
    if (_SignupviewTextEditingControllers.containsKey(key)) {
      return _SignupviewTextEditingControllers[key]!;
    }

    _SignupviewTextEditingControllers[key] =
        TextEditingController(text: initialValue);
    return _SignupviewTextEditingControllers[key]!;
  }

  FocusNode _getFormFocusNode(String key) {
    if (_SignupviewFocusNodes.containsKey(key)) {
      return _SignupviewFocusNodes[key]!;
    }
    _SignupviewFocusNodes[key] = FocusNode();
    return _SignupviewFocusNodes[key]!;
  }

  /// Registers a listener on every generated controller that calls [model.setData()]
  /// with the latest textController values
  void syncFormWithViewModel(FormStateHelper model) {
    fullnameController.addListener(() => _updateFormData(model));
    emailController.addListener(() => _updateFormData(model));
    phoneNumberController.addListener(() => _updateFormData(model));
    passwordController.addListener(() => _updateFormData(model));
    confirmpasswordController.addListener(() => _updateFormData(model));

    _updateFormData(model, forceValidate: _autoTextFieldValidation);
  }

  /// Registers a listener on every generated controller that calls [model.setData()]
  /// with the latest textController values
  @Deprecated(
    'Use syncFormWithViewModel instead.'
    'This feature was deprecated after 3.1.0.',
  )
  void listenToFormUpdated(FormViewModel model) {
    fullnameController.addListener(() => _updateFormData(model));
    emailController.addListener(() => _updateFormData(model));
    phoneNumberController.addListener(() => _updateFormData(model));
    passwordController.addListener(() => _updateFormData(model));
    confirmpasswordController.addListener(() => _updateFormData(model));

    _updateFormData(model, forceValidate: _autoTextFieldValidation);
  }

  /// Updates the formData on the FormViewModel
  void _updateFormData(FormStateHelper model, {bool forceValidate = false}) {
    model.setData(
      model.formValueMap
        ..addAll({
          FullnameValueKey: fullnameController.text,
          EmailValueKey: emailController.text,
          PhoneNumberValueKey: phoneNumberController.text,
          PasswordValueKey: passwordController.text,
          ConfirmpasswordValueKey: confirmpasswordController.text,
        }),
    );

    if (_autoTextFieldValidation || forceValidate) {
      updateValidationData(model);
    }
  }

  bool validateFormFields(FormViewModel model) {
    _updateFormData(model, forceValidate: true);
    return model.isFormValid;
  }

  /// Calls dispose on all the generated controllers and focus nodes
  void disposeForm() {
    // The dispose function for a TextEditingController sets all listeners to null

    for (var controller in _SignupviewTextEditingControllers.values) {
      controller.dispose();
    }
    for (var focusNode in _SignupviewFocusNodes.values) {
      focusNode.dispose();
    }

    _SignupviewTextEditingControllers.clear();
    _SignupviewFocusNodes.clear();
  }
}

extension ValueProperties on FormStateHelper {
  bool get hasAnyValidationMessage => this
      .fieldsValidationMessages
      .values
      .any((validation) => validation != null);

  bool get isFormValid {
    if (!_autoTextFieldValidation) this.validateForm();

    return !hasAnyValidationMessage;
  }

  String? get fullnameValue => this.formValueMap[FullnameValueKey] as String?;
  String? get emailValue => this.formValueMap[EmailValueKey] as String?;
  String? get phoneNumberValue =>
      this.formValueMap[PhoneNumberValueKey] as String?;
  String? get passwordValue => this.formValueMap[PasswordValueKey] as String?;
  String? get confirmpasswordValue =>
      this.formValueMap[ConfirmpasswordValueKey] as String?;

  set fullnameValue(String? value) {
    this.setData(
      this.formValueMap..addAll({FullnameValueKey: value}),
    );

    if (_SignupviewTextEditingControllers.containsKey(FullnameValueKey)) {
      _SignupviewTextEditingControllers[FullnameValueKey]?.text = value ?? '';
    }
  }

  set emailValue(String? value) {
    this.setData(
      this.formValueMap..addAll({EmailValueKey: value}),
    );

    if (_SignupviewTextEditingControllers.containsKey(EmailValueKey)) {
      _SignupviewTextEditingControllers[EmailValueKey]?.text = value ?? '';
    }
  }

  set phoneNumberValue(String? value) {
    this.setData(
      this.formValueMap..addAll({PhoneNumberValueKey: value}),
    );

    if (_SignupviewTextEditingControllers.containsKey(PhoneNumberValueKey)) {
      _SignupviewTextEditingControllers[PhoneNumberValueKey]?.text =
          value ?? '';
    }
  }

  set passwordValue(String? value) {
    this.setData(
      this.formValueMap..addAll({PasswordValueKey: value}),
    );

    if (_SignupviewTextEditingControllers.containsKey(PasswordValueKey)) {
      _SignupviewTextEditingControllers[PasswordValueKey]?.text = value ?? '';
    }
  }

  set confirmpasswordValue(String? value) {
    this.setData(
      this.formValueMap..addAll({ConfirmpasswordValueKey: value}),
    );

    if (_SignupviewTextEditingControllers.containsKey(
        ConfirmpasswordValueKey)) {
      _SignupviewTextEditingControllers[ConfirmpasswordValueKey]?.text =
          value ?? '';
    }
  }

  bool get hasFullname =>
      this.formValueMap.containsKey(FullnameValueKey) &&
      (fullnameValue?.isNotEmpty ?? false);
  bool get hasEmail =>
      this.formValueMap.containsKey(EmailValueKey) &&
      (emailValue?.isNotEmpty ?? false);
  bool get hasPhoneNumber =>
      this.formValueMap.containsKey(PhoneNumberValueKey) &&
      (phoneNumberValue?.isNotEmpty ?? false);
  bool get hasPassword =>
      this.formValueMap.containsKey(PasswordValueKey) &&
      (passwordValue?.isNotEmpty ?? false);
  bool get hasConfirmpassword =>
      this.formValueMap.containsKey(ConfirmpasswordValueKey) &&
      (confirmpasswordValue?.isNotEmpty ?? false);

  bool get hasFullnameValidationMessage =>
      this.fieldsValidationMessages[FullnameValueKey]?.isNotEmpty ?? false;
  bool get hasEmailValidationMessage =>
      this.fieldsValidationMessages[EmailValueKey]?.isNotEmpty ?? false;
  bool get hasPhoneNumberValidationMessage =>
      this.fieldsValidationMessages[PhoneNumberValueKey]?.isNotEmpty ?? false;
  bool get hasPasswordValidationMessage =>
      this.fieldsValidationMessages[PasswordValueKey]?.isNotEmpty ?? false;
  bool get hasConfirmpasswordValidationMessage =>
      this.fieldsValidationMessages[ConfirmpasswordValueKey]?.isNotEmpty ??
      false;

  String? get fullnameValidationMessage =>
      this.fieldsValidationMessages[FullnameValueKey];
  String? get emailValidationMessage =>
      this.fieldsValidationMessages[EmailValueKey];
  String? get phoneNumberValidationMessage =>
      this.fieldsValidationMessages[PhoneNumberValueKey];
  String? get passwordValidationMessage =>
      this.fieldsValidationMessages[PasswordValueKey];
  String? get confirmpasswordValidationMessage =>
      this.fieldsValidationMessages[ConfirmpasswordValueKey];
}

extension Methods on FormStateHelper {
  setFullnameValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[FullnameValueKey] = validationMessage;
  setEmailValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[EmailValueKey] = validationMessage;
  setPhoneNumberValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[PhoneNumberValueKey] = validationMessage;
  setPasswordValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[PasswordValueKey] = validationMessage;
  setConfirmpasswordValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[ConfirmpasswordValueKey] =
          validationMessage;

  /// Clears text input fields on the Form
  void clearForm() {
    fullnameValue = '';
    emailValue = '';
    phoneNumberValue = '';
    passwordValue = '';
    confirmpasswordValue = '';
  }

  /// Validates text input fields on the Form
  void validateForm() {
    this.setValidationMessages({
      FullnameValueKey: getValidationMessage(FullnameValueKey),
      EmailValueKey: getValidationMessage(EmailValueKey),
      PhoneNumberValueKey: getValidationMessage(PhoneNumberValueKey),
      PasswordValueKey: getValidationMessage(PasswordValueKey),
      ConfirmpasswordValueKey: getValidationMessage(ConfirmpasswordValueKey),
    });
  }
}

/// Returns the validation message for the given key
String? getValidationMessage(String key) {
  final validatorForKey = _SignupviewTextValidations[key];
  if (validatorForKey == null) return null;

  String? validationMessageForKey = validatorForKey(
    _SignupviewTextEditingControllers[key]!.text,
  );

  return validationMessageForKey;
}

/// Updates the fieldsValidationMessages on the FormViewModel
void updateValidationData(FormStateHelper model) =>
    model.setValidationMessages({
      FullnameValueKey: getValidationMessage(FullnameValueKey),
      EmailValueKey: getValidationMessage(EmailValueKey),
      PhoneNumberValueKey: getValidationMessage(PhoneNumberValueKey),
      PasswordValueKey: getValidationMessage(PasswordValueKey),
      ConfirmpasswordValueKey: getValidationMessage(ConfirmpasswordValueKey),
    });
