import 'package:bravoo/core/app_state.dart';
import 'package:bravoo/presentation/features/controller/google_controller.dart';
import 'package:bravoo/presentation/features/draw_page/draw_page_view.dart';
import 'package:bravoo/presentation/features/forgot_password/forgot_password_view.dart';
import 'package:bravoo/presentation/features/login/controller/login_controller.dart';
import 'package:bravoo/presentation/features/signup/signup_view.dart';
import 'package:bravoo/presentation/shared/app_asset_image.dart';
import 'package:bravoo/presentation/shared/app_social_button.dart';
import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/shared/app_text_form_field.dart';
import 'package:bravoo/presentation/shared/utils/form_validators.dart';
import 'package:bravoo/presentation/shared/utils/utils.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:bravoo/router/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginView extends ConsumerStatefulWidget {
  static const route = AppRoute(path: '/login-view', name: 'login-view');

  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  bool obscureText = true;
  final _passwordCtrl = TextEditingController();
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
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loginState = ref.watch(loginControllerProvider);
    final loginController = ref.read(loginControllerProvider.notifier);
    final googleController = ref.read(googleControllerProvider.notifier);

    final isLoading = loginState == AppState.busy;

    ref.listen<AppState>(loginControllerProvider, (previous, next) {
      if (next == AppState.success) {
        context.pushNamed(DrawPageView.route.name);
      }

      if (next == AppState.failed) {
        ErrorHandlerToast.showError(
          message: 'Invalid credentials. Please try again.',
          duration: Duration(seconds: 5),
        );
      }
    });

    ref.listen<AppState>(googleControllerProvider, (previous, next) {
      if (next == AppState.success) {
        context.pushNamed(DrawPageView.route.name);
      }

      if (next == AppState.failed) {
        ErrorHandlerToast.showError(
          message: 'Google sign-in failed. Try again.',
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
                    child: SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              text: "Continue to log in",
                              style: GoogleFonts.manrope(
                                color: AppColors.defaultText,
                                fontWeight: FontWeight.w500,
                                fontSize: 20.sp,
                              ),
                            ),
                            Gap(4.h),
                            AppText(
                              text: "Let's get you started.",
                              style: GoogleFonts.manrope(
                                color: AppColors.secondaryText,
                                fontWeight: FontWeight.w400,
                                fontSize: 14.sp,
                              ),
                            ),
                            Gap(20.h),
                            AppTextFormField(
                              hint: 'Email address',
                              ctrl: _emailCtrl,
                              validator: MyFormValidator.validateEmail,
                              onChanged: (_) => _validateForm(),
                            ),
                            Gap(8.h),
                            AppTextFormField(
                              hint: 'Password',
                              obscure: obscureText,
                              ctrl: _passwordCtrl,
                              suffixIcon: IconButton(
                                color: AppColors.gray800,
                                icon: Icon(
                                  obscureText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  size: 20.sp,
                                ),
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                              ),
                              validator: MyFormValidator.validatePassword,
                              onChanged: (_) => _validateForm(),
                            ),
                            Gap(16.h),
                            AppSocialButton(
                              text2: 'Continue',
                              isLoading: isLoading,
                              onTap: () async {
                                if (!_formKey.currentState!.validate()) {
                                  return;
                                }
                                await loginController.login(
                                  _emailCtrl.text.trim(),
                                  _passwordCtrl.text.trim(),
                                );
                              },
                              colors: AppColors.gray900,
                              useGradient: false,
                              borderColors: AppColors.loginText.withOpacity(
                                .15,
                              ),
                            ),
                            Gap(8.h),
                            Align(
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () => context.pushNamed(
                                  ForgotPasswordView.route.name,
                                ),
                                child: AppText(
                                  textAlign: TextAlign.right,
                                  text: "Forgot your password?",
                                  style: GoogleFonts.manrope(
                                    color: AppColors.loginText,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.sp,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ),
                            Gap(16.h),
                            Center(
                              child: AppText(
                                text: "OR",
                                style: GoogleFonts.poppins(
                                  color: AppColors.secondaryText,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ),
                            Gap(16.h),
                            AppSocialButton(
                              text: 'Continue with Google',
                              onTap: () async {
                                await googleController.googleSignup();
                              },
                              imageString: AppAssetImage.google,
                              borderColors: AppColors.borderGreen,
                              centerTitle: true,
                            ),
                            Gap(16.h),
                            AppSocialButton(
                              text: 'Continue with Apple',
                              onTap: () async {
                                await googleController.googleSignup();
                              },
                              imageString: AppAssetImage.apple,
                              borderColors: AppColors.borderGreen,
                              centerTitle: true,
                            ),
                            Gap(26.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  text: "Don't have an account?",
                                  style: GoogleFonts.manrope(
                                    color: AppColors.secondaryText,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.sp,
                                  ),
                                ),
                                Gap(2.w),
                                InkWell(
                                  onTap: () =>
                                      context.pushNamed(SignUpView.route.name),
                                  child: AppText(
                                    text: "Sign up",
                                    style: GoogleFonts.manrope(
                                      color: AppColors.loginText,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 15.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            AppText(
                              text:
                                  "By continuing you agree to the Rules and Policy",
                              style: GoogleFonts.manrope(
                                color: AppColors.secondaryText,
                                fontWeight: FontWeight.w400,
                                fontSize: 15.sp,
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
