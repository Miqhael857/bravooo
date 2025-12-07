import 'package:bravoo/core/app_state.dart';
import 'package:bravoo/presentation/features/forgot_password/controller/forgot_password_controller.dart';
import 'package:bravoo/presentation/shared/app_asset_image.dart';
import 'package:bravoo/presentation/shared/app_social_button.dart';
import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/shared/app_text_form_field.dart';
import 'package:bravoo/presentation/shared/utils/form_validators.dart';
import 'package:bravoo/presentation/shared/utils/utils.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:bravoo/router/app_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ForgotPasswordView extends ConsumerStatefulWidget {
  static const route = AppRoute(
    path: '/forgot-password',
    name: 'forgot-password',
  );

  const ForgotPasswordView({super.key});

  @override
  ConsumerState<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends ConsumerState<ForgotPasswordView> {
  bool obscureText = true;
  final _emailCtrl = TextEditingController();
  bool isFormValid = false;
  final _formKey = GlobalKey<FormState>();

  void _validateForm() {
    setState(() {
      isFormValid = _formKey.currentState?.validate() ?? false;
    });
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final forgotPasswordState = ref.watch(forgotControllerProvider);
    final forgotPasswordController = ref.read(
      forgotControllerProvider.notifier,
    );

    final isLoading = forgotPasswordState == AppState.busy;

    ref.listen<AppState>(forgotControllerProvider, (previous, next) {
      if (next == AppState.success) {
        ErrorHandlerToast.showSuccess(
          message:
              'We\'ve sent a reset token to your email.\nPlease check your inbox and use the token to reset your password',
          duration: Duration(seconds: 6),
        );
      }

      if (next == AppState.failed) {
        ErrorHandlerToast.showError(
          message: 'Something went wrong, Please try again.',
          duration: Duration(seconds: 5),
        );
      }
    });
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssetImage.signUpPng, fit: BoxFit.cover),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 17.h),
              height: MediaQuery.of(context).size.height * 0.68,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              child: Column(
                children: [
                  Gap(12.h),
                  Center(child: SvgPicture.asset(AppAssetImage.rectangle)),
                  Gap(20.h),
                  Expanded(
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: "Enter your email",
                              style: GoogleFonts.manrope(
                                color: AppColors.defaultText,
                                fontWeight: FontWeight.w500,
                                fontSize: 20.sp,
                              ),
                            ),
                            Gap(4.h),
                            AppText(
                              text:
                                  "Enter your email and we will send you a code",
                              style: GoogleFonts.manrope(
                                color: AppColors.secondaryText,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                            ),
                            Gap(20.h),
                            AppTextFormField(
                              hint: 'Enter your email',
                              ctrl: _emailCtrl,
                              validator: MyFormValidator.validateEmail,
                              onChanged: (_) => _validateForm(),
                            ),
                            Gap(9.h),
                            AppSocialButton(
                              text2: 'Send code',
                              isLoading: isLoading,
                              onTap: () async {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }
                                await forgotPasswordController.forgotPassword(
                                  _emailCtrl.text.trim(),
                                );
                              },
                              colors: AppColors.gray900,
                              useGradient: false,
                              borderColors: AppColors.loginText.withOpacity(
                                .15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
