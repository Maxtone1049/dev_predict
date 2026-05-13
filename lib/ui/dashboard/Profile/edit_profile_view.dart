import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Common/Button/ButtonWidget.dart';
import 'package:betspae/Common/Button/Model/ButtonConfig.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/Profile/model/update_profile_model.dart';
import 'package:betspae/ui/dashboard/Profile/widgets/profile_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key, required this.model});
  final ProfileViewmodel model;

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _phoneFocus = FocusNode();

  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    )..forward();
    for (final c in [_nameCtrl, _emailCtrl, _phoneCtrl]) {
      c.addListener(() => setState(() => _hasChanges = true));
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  Animation<double> _fade(double s, double e) => CurvedAnimation(
      parent: _ctrl, curve: Interval(s, e, curve: Curves.easeOut));

  Animation<Offset> _slide(double s, double e) =>
      Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
          CurvedAnimation(
              parent: _ctrl, curve: Interval(s, e, curve: Curves.easeOut)));

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
        viewModelBuilder: () => locator<ProfileViewmodel>(),
        disposeViewModel: false,
        builder: (_, model, __) {
          return BodyWidget(
            config: BodyConfig(
              backgroundColor: AppColors.bg,
              child: Column(children: [
                // ── Top bar ─────────────────────────────────────────────────────
                FadeTransition(
                  opacity: _fade(0.0, 0.4),
                  child: TopBarEditProfile(hasChanges: _hasChanges),
                ),
                // ── Scrollable content ───────────────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 40.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 28.h),

                        // Avatar
                        FadeTransition(
                          opacity: _fade(0.05, 0.45),
                          child: SlideTransition(
                            position: _slide(0.05, 0.45),
                            child: AvatarPicker(name: model.name),
                          ),
                        ),
                        SizedBox(height: 32.h),

                        // Section label
                        FadeTransition(
                          opacity: _fade(0.2, 0.6),
                          child: SlideTransition(
                            position: _slide(0.2, 0.6),
                            child:
                                const SectionLabel(label: 'Personal Details'),
                          ),
                        ),
                        SizedBox(height: 14.h),

                        // Fields card
                        FadeTransition(
                          opacity: _fade(0.25, 0.65),
                          child: SlideTransition(
                            position: _slide(0.25, 0.65),
                            child: FieldCard(children: [
                              InputField(
                                controller: _nameCtrl,
                                focusNode: _nameFocus,
                                label: 'Full Name',
                                hint: model.name,
                                icon: Icons.person_outline_rounded,
                                inputAction: TextInputAction.next,
                                onSubmitted: (_) => _emailFocus.requestFocus(),
                              ),
                              const FieldDivider(),
                              InputField(
                                controller: _emailCtrl,
                                focusNode: _emailFocus,
                                label: 'Email Address',
                                hint: model.email,
                                icon: Icons.mail_outline_rounded,
                                keyboardType: TextInputType.emailAddress,
                                inputAction: TextInputAction.next,
                                onSubmitted: (_) => _phoneFocus.requestFocus(),
                              ),
                              const FieldDivider(),
                              InputField(
                                controller: _phoneCtrl,
                                focusNode: _phoneFocus,
                                label: 'Phone Number',
                                hint: model.phoneNumber,
                                icon: Icons.phone_outlined,
                                keyboardType: TextInputType.phone,
                                inputAction: TextInputAction.done,
                                onSubmitted: (_) =>
                                    FocusScope.of(context).unfocus(),
                              ),
                            ]),
                          ),
                        ),
                        SizedBox(height: 36.h),

                        // Save button
                        FadeTransition(
                          opacity: _fade(0.45, 0.85),
                          child: SlideTransition(
                            position: _slide(0.45, 0.85),
                            child: ButtonWidget(
                              config: ButtonConfig(
                                  loading: model.isLoading ?? false,
                                  text: "Save Changes",
                                  height: 50,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  onPressed: () {
                                    model.updateUser(
                                        UpdateProfileModel(
                                          name: _nameCtrl.text.isEmpty
                                              ? model.name
                                              : _nameCtrl.text,
                                          email: _emailCtrl.text.isEmpty
                                              ? model.email
                                              : _emailCtrl.text,
                                          phoneNumber: _phoneCtrl.text.isEmpty
                                              ? model.phoneNumber
                                              : _phoneCtrl.text,
                                        ),
                                        context);
                                  }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          );
        });
  }
}
