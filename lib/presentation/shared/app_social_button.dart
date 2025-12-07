import 'package:bravoo/presentation/shared/app_loader.dart';
import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class AppSocialButton extends StatelessWidget {
  final VoidCallback onTap;
  final String? text;
  final String? text2;
  final bool isPressed;
  final String? imageString;
  final Color? colors;
  final Color? textColors;
  final Color borderColors;
  final bool centerTitle;
  final bool centerImage;
  final bool useGradient;
  final bool isLoading;

  const AppSocialButton({
    super.key,
    required this.onTap,
    this.text,
    this.isPressed = false,
    this.imageString,
    this.colors,
    this.centerTitle = false,
    this.centerImage = false,
    this.text2,
    this.useGradient = true,
    required this.borderColors,
    this.textColors,
    this.isLoading = false,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 343.w,
            height: 66.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(color: borderColors, width: 1.w),
            ),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: colors ?? AppColors.white,
                  borderRadius: BorderRadius.circular(28),
                  gradient: useGradient
                      ? const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFFFFFFFF), Color(0xFFF3F3F3)],
                        )
                      : null,

                  boxShadow: centerTitle
                      ? [
                          BoxShadow(
                            offset: const Offset(0, 1),
                            blurRadius: 1,
                            color: const Color(0x1A000000),
                          ),
                          BoxShadow(
                            offset: const Offset(0, 2),
                            blurRadius: 2,
                            color: const Color(0x17000000),
                          ),
                          BoxShadow(
                            offset: const Offset(0, 6),
                            blurRadius: 3,
                            color: const Color(0x0D000000),
                          ),
                          BoxShadow(
                            offset: const Offset(0, 10),
                            blurRadius: 4,
                            color: const Color(0x03000000),
                          ),
                          BoxShadow(
                            offset: const Offset(0, 16),
                            blurRadius: 4,
                            color: const Color(0x00000000),
                          ),
                        ]
                      : [
                          const BoxShadow(
                            offset: Offset(0, 2),
                            blurRadius: 4,
                            spreadRadius: 0,
                            color: Color(0x1A000000),
                          ),

                          const BoxShadow(
                            offset: Offset(0, 6),
                            blurRadius: 6,
                            spreadRadius: 0,
                            color: Color(0x17000000),
                          ),

                          const BoxShadow(
                            offset: Offset(0, 14),
                            blurRadius: 9,
                            spreadRadius: 0,
                            color: Color(0x0D000000),
                          ),

                          const BoxShadow(
                            offset: Offset(0, 26),
                            blurRadius: 10,
                            spreadRadius: 0,
                            color: Color(0x03000000),
                          ),

                          const BoxShadow(
                            offset: Offset(0, 40),
                            blurRadius: 11,
                            spreadRadius: 0,
                            color: Color(0x00000000),
                          ),

                          const BoxShadow(
                            offset: Offset(-4, 13),
                            blurRadius: 19,
                            spreadRadius: 0,
                            color: Color(0x80ECD6FF),
                          ),
                        ],
                ),
                child: centerTitle
                    ? Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 17.h, 87.w, 17.h),
                        child: centerImage
                            ? Row(
                                children: [
                                  SvgPicture.asset(imageString ?? ''),
                                  const Spacer(),
                                  AppText(
                                    text: text ?? '',
                                    style: GoogleFonts.dmSans(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                ],
                              )
                            : Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(imageString ?? ''),
                                    const Spacer(),
                                    AppText(
                                      text: text ?? '',
                                      style: GoogleFonts.dmSans(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 16.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      )
                    : isLoading
                    ? const AppLoader()
                    : Center(
                        child: AppText(
                          text: text2 ?? '',
                          style: GoogleFonts.dmSans(
                            fontWeight: FontWeight.w400,
                            fontSize: 16.sp,
                            color: AppColors.white,
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
