import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerUserWidget extends StatelessWidget {
  final Widget? child;
  final int borderRadius;
  const TimerUserWidget({super.key, this.child, this.borderRadius = 6});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius.r),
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

      child:
          child ??
          Center(
            child: ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [Colors.white, Color(0xFF999999)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ).createShader(bounds),
              child: AppText(
                textAlign: TextAlign.center,
                text: '4,327 users have entered so far',
                style: GoogleFonts.baloo2(
                  color: AppColors.white,
                  fontWeight: FontWeight.w400,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
    );
  }
}
