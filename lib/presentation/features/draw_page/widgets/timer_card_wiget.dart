import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerCardWidget extends StatelessWidget {
  final String time;
  final String header;

  const TimerCardWidget({super.key, required this.time, required this.header});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: AppColors.white.withOpacity(.10),
        border: Border.all(width: 1.w, color: Color(0xFF0000000A)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 2),
            blurRadius: 8,
            color: const Color(0xFF0000001F),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 13.63.w, vertical: 2.5.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [Colors.white, Colors.white.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ).createShader(bounds),
              child: AppText(
                textAlign: TextAlign.center,
                text: time,
                style: GoogleFonts.baloo2(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 23.sp,
                ),
              ),
            ),
            Gap(4.h),
            AppText(
              textAlign: TextAlign.center,
              text: header,
              style: GoogleFonts.manrope(
                color: AppColors.white.withOpacity(.48),
                fontWeight: FontWeight.w600,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
