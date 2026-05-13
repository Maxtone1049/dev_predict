import 'package:betspae/Core/CoreFolder/app.locator.dart';
import 'package:betspae/Core/Theme/theme_helper.dart';
import 'package:betspae/Core/Theme/theme_viewmodel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

import '../../assets/app_colors.dart';
import '../../assets/app_image.dart';
import '../Image/ImageView.dart';
import '../Image/Model/ImageConfig.dart';
import '../TextView/Models/TextViewConfig.dart';
import '../TextView/TextView.dart';
import 'Model/BodyConfig.dart';

class BodyWidget extends StatelessWidget {
  final BodyConfig? config;

  const BodyWidget({required this.config, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ThemeViewModel>.reactive(
      viewModelBuilder: () => locator<ThemeViewModel>(),
      disposeViewModel: false,
      builder: (context, themeViewModel, _) {
        return WillPopScope(
          child: Stack(
            children: [
              Scaffold(
                backgroundColor: config?.backgroundColor ??
                    ThemeHelper.getBackgroundColor(
                        context, themeViewModel.themeMode),
                appBar: config!.showAppBar
                    ? AppBar(
                        centerTitle: config!.centerTitle,
                        automaticallyImplyLeading:
                            config!.automaticallyImplyLeading,
                        actions: config?.actions,
                        elevation: config?.elevation,
                        iconTheme: IconThemeData(
                          color: ThemeHelper.getColor(
                              context, 'icon', themeViewModel.themeMode),
                        ),
                        backgroundColor: config?.appbarBackgroundColor ??
                            ThemeHelper.getColor(
                              context,
                              'appBar',
                              themeViewModel.themeMode,
                            ),
                        leading: config!.showLeadingWidget
                            ? config?.leadingWidget ??
                                CupertinoButton(
                                  onPressed: config?.onPressed,
                                  child: ImageView(
                                    imageConfig: ImageConfig(
                                      imageURL: config?.leadingIcon ??
                                          AppImage.closeOutlined,
                                      imageType: ImageType.asset,
                                    ),
                                  ),
                                )
                            : null,
                        title: TextView(
                          config: TextViewConfig(
                              text: config?.appBarTitle ?? '',
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                      fontSize: 16.sp,
                                      color: config?.appbarTitleColor ??
                                          ThemeHelper.getColor(
                                              context,
                                              'appBarText',
                                              themeViewModel.themeMode),
                                      fontWeight: FontWeight.w500)),
                        ),
                        bottom: config?.tabs != null
                            ? TabBar(tabs: config!.tabs!)
                            : null,
                      )
                    : null,
                body: SafeArea(
                  minimum: config?.childPadding ??
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: GestureDetector(
                    onTap: () => FocusScope.of(context).unfocus(),
                    child: config?.child,
                  ),
                ),
                bottomNavigationBar: config?.bottomNavigationBar,
                floatingActionButton: config!.floatingActionButton,
              ),
              Visibility(
                  visible: config?.loading ?? false,
                  child: Container(
                      height: double.infinity,
                      width: double.infinity,
                      color: ThemeHelper.getColor(
                          context, 'overlay', themeViewModel.themeMode),
                      child: Loader(themeMode: themeViewModel.themeMode)))
            ],
          ),
          onWillPop: () async => config?.automaticallyImplyLeading ?? true,
        );
      },
    );
  }
}

class Loader extends StatelessWidget {
  const Loader({super.key, this.size = 350, this.themeMode});

  final int? size;
  final ThemeMode? themeMode;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: ThemeHelper.getColor(context, 'loader', themeMode),
      ),
    );
  }
}
