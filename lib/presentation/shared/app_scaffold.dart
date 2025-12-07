import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget body;
  final Widget? floatingActionButton;
  final PreferredSizeWidget? bottom;
  final String? leadingText;
  final Widget? leadingWidget;
  final bool hasLeading;
  final Color? appbarBackgroundColor;
  final double? elevation;
  final List<Widget>? actions;

  const AppScaffold({
    super.key,
    this.title,
    required this.body,
    this.floatingActionButton,
    this.actions,
    this.bottom,
    this.leadingText,
    this.leadingWidget,
    this.hasLeading = false,
    this.appbarBackgroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarBackgroundColor,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppColors.white,
          systemNavigationBarColor: AppColors.white,
          systemNavigationBarIconBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
        elevation: elevation,
        leading: Container(
          padding: EdgeInsets.only(left: 5.w),
          child:
              leadingWidget ??
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 30.w, child: const BackButton()),
                  Gap(5.w),
                  if (hasLeading)
                    Flexible(
                      child: InkWell(
                        onTap: context.pop,
                        child: AppText(
                          text: leadingText ?? '',
                          fontSize: 17,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                ],
              ),
        ),
        title: AppText(text: title ?? '', fontSize: 17),
        centerTitle: true,
        titleSpacing: 0,
        leadingWidth: hasLeading
            ? 140.w
            : (leadingWidget != null ? null : 40.w),
        actions: actions,
        bottom: bottom,
      ),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }
}
