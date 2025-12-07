import 'package:bravoo/presentation/features/draw_page/widgets/countdown_widget.dart';
import 'package:bravoo/presentation/features/draw_page/widgets/invite_button_widget.dart';
import 'package:bravoo/presentation/features/draw_page/widgets/timer_user_widget.dart';
import 'package:bravoo/presentation/shared/app_asset_image.dart';
import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/shared/utils/utils.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:bravoo/router/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class DrawPageView extends StatefulWidget {
  static const route = AppRoute(path: '/draw-page', name: 'draw-page');

  const DrawPageView({super.key});

  @override
  State<DrawPageView> createState() => _DrawPageViewState();
}

class _DrawPageViewState extends State<DrawPageView> {
  final List<Map<String, String>> _socialPlatforms = [
    {'name': 'Whatsapp', 'image': AppAssetImage.whatsapp},
    {'name': 'X (Twitter)', 'image': AppAssetImage.twitter},
    {'name': 'Linkedin', 'image': AppAssetImage.linkedin},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssetImage.joinDraw, fit: BoxFit.fill),
          ),
          Positioned(
            top: 50.h,
            left: 16.w,
            right: 16.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 35.w),
                      child: InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                          size: 16.sp,
                        ),
                      ),
                    ),
                    Gap(40.w),
                    Center(
                      child: AppText(
                        textAlign: TextAlign.center,
                        text: "Enter to win the Oraimo\nOpenSnap!",
                        style: GoogleFonts.baloo2(
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 24.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                Image.asset(AppAssetImage.podsBackgrounds, fit: BoxFit.fill),
              ],
            ),
          ),
          Positioned(
            top: 310.h,
            left: 16.w,
            right: 16.w,
            child: Container(
              padding: EdgeInsets.all(10),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFF2C0066),
                border: Border.all(color: Color(0x0A000000), width: 1.w),
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1AAAA7A7),
                    offset: Offset(0, 1),
                    blurRadius: 3,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x17AAA7A7),
                    offset: Offset(0, 5),
                    blurRadius: 5,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x0DAAA7A7),
                    offset: Offset(0, 12),
                    blurRadius: 7,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x03AAA7A7),
                    offset: Offset(0, 21),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x00AAA7A7),
                    offset: Offset(0, 33),
                    blurRadius: 9,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppText(
                    textAlign: TextAlign.center,
                    text: "DRAW ENDS IN",
                    style: GoogleFonts.manrope(
                      color: AppColors.white.withOpacity(.24),
                      fontWeight: FontWeight.w700,
                      fontSize: 12.sp,
                    ),
                  ),
                  Gap(10.h),
                  CountdownWidget(),
                  Gap(10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 6.h,
                      horizontal: 32.w,
                    ),
                    child: TimerUserWidget(),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 475.h,
            left: 16.w,
            right: 16.w,
            bottom: 0,
            child: Padding(
              padding: EdgeInsets.only(bottom: 16.h),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0x14FFFFFF),
                  border: Border.all(
                    color: AppColors.white.withOpacity(.10),
                    width: 1.w,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset(
                        AppAssetImage.speaker,
                        width: 36.5.w,
                        height: 40.h,
                      ),
                      Gap(14.h),
                      AppText(
                        textAlign: TextAlign.center,
                        text: "Qualification Rule",
                        style: GoogleFonts.baloo2(
                          color: AppColors.white,
                          fontWeight: FontWeight.w400,
                          fontSize: 16.sp,
                        ),
                      ),
                      Gap(8.h),
                      AppText(
                        textAlign: TextAlign.center,
                        text:
                            "Invite at least 2 friends who sign up\nthrough your link to qualify.",
                        style: GoogleFonts.baloo2(
                          color: AppColors.white.withOpacity(.70),
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                      ),
                      Gap(5),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 0),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Color(0x14FFFFFF),
                            border: Border.all(
                              color: AppColors.white.withOpacity(.10),
                              width: 1.w,
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16.r),
                              topRight: Radius.circular(16.r),
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                              vertical: 20.h,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                InviteButtonWidget(
                                  imageString: AppAssetImage.human,
                                  text: 'Invite Friends Now',
                                  onTap: () {},
                                  colors: AppColors.white,
                                  useGradient: false,
                                  borderColors: AppColors.loginText.withOpacity(
                                    .15,
                                  ),
                                  centerTitle: true,
                                ),
                                Gap(12.h),
                                Container(
                                  width: 84.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    color: Color(0x14FFFFFF),
                                    border: Border.all(
                                      color: AppColors.white.withOpacity(.10),
                                      width: 1.w,
                                    ),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        AppAssetImage.faceAvatarPng,
                                        width: 24.w,
                                        height: 24.h,
                                      ),
                                      Gap(8.w),
                                      AppText(
                                        text: '|',
                                        color: AppColors.white,
                                      ),
                                      Gap(8.w),
                                      Icon(
                                        Icons.person_outline_outlined,
                                        color: AppColors.white,
                                        size: 24.sp,
                                      ),
                                    ],
                                  ),
                                ),
                                Gap(12.h),
                                AppText(
                                  textAlign: TextAlign.center,
                                  text:
                                      "Once your second friend joins, you're \nautomatically entered.",
                                  style: GoogleFonts.baloo2(
                                    color: AppColors.gray500,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.sp,
                                  ),
                                ),
                                Gap(24.h),
                                Divider(
                                  height: 1.h,
                                  color: AppColors.white.withOpacity(.80),
                                ),
                                Gap(24.h),
                                AppText(
                                  textAlign: TextAlign.center,
                                  text: "Invite your friends quick & easy.",
                                  style: GoogleFonts.baloo2(
                                    color: AppColors.white.withOpacity(.64),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14.sp,
                                  ),
                                ),
                                Gap(10.h),
                                TimerUserWidget(
                                  borderRadius: 12,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 8.h,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        AppText(
                                          textAlign: TextAlign.center,
                                          text: "https://Bravoo.ref.12419",
                                          style: GoogleFonts.manrope(
                                            color: AppColors.white,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        Gap(10.w),
                                        InkWell(
                                          onTap: () async {
                                            await Clipboard.setData(
                                              ClipboardData(
                                                text:
                                                    "https://Bravoo.ref.12419",
                                              ),
                                            );
                                            ErrorHandlerToast.showErrorToast(
                                              'Copied',
                                            );
                                          },
                                          child: SvgPicture.asset(
                                            AppAssetImage.copy,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Gap(20.w),
                                Row(
                                  children: _socialPlatforms.map((platform) {
                                    return Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 5.w,
                                        ),
                                        child: TimerUserWidget(
                                          borderRadius: 12,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              vertical: 17.7.h,
                                              horizontal: 8.w,
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  platform['image'] as String,
                                                  width: 31.w,
                                                  height: 32.h,
                                                ),
                                                Gap(10.h),
                                                AppText(
                                                  textAlign: TextAlign.center,
                                                  text:
                                                      platform['name']
                                                          as String,
                                                  style: GoogleFonts.manrope(
                                                    color: AppColors.white
                                                        .withOpacity(.64),
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 10.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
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
            ),
          ),
        ],
      ),
    );
  }
}
