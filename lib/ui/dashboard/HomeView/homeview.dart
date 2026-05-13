import 'package:betspae/Common/Body/BodyWidget.dart';
import 'package:betspae/Common/Body/Model/BodyConfig.dart';
import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/bethelpers/viewmodel/profile_viewmodel.dart';
import 'package:betspae/assets/app_colors.dart';
import 'package:betspae/ui/dashboard/HomeView/widgets/home_content.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

// ─── Palette ──────────────────────────────────────────────────────────────────

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProfileViewmodel>.reactive(
      viewModelBuilder: () => locator<ProfileViewmodel>(),
      disposeViewModel: false,
      onViewModelReady: (model) {
        WidgetsBinding.instance.addPostFrameCallback((_) async{
          await model.userInfo(context);
          await model.userSubStatus();
        });
      },
      builder: (_, model, __) {
        return BodyWidget(
          config: BodyConfig(
            backgroundColor: AppColors.bg,
            child: HomeContent(model: model),
          ),
        );
      },
    );
  }
}
