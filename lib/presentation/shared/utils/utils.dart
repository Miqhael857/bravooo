import 'package:bravoo/presentation/shared/app_text.dart';
import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:toastification/toastification.dart';

class ErrorHandlerToast {
  static BuildContext? _globalContext;

  /// Set the global context once when the app starts
  static void setGlobalContext(BuildContext context) {
    _globalContext = context;
  }

  static showErrorToast(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      backgroundColor: AppColors.secondaryText,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
  }

  static void showError({
    required String message,
    String? title,
    Duration? duration,
  }) {
    final context = _globalContext;
    if (context == null) {
      return;
    }

    toastification.showCustom(
      context: context,
      autoCloseDuration: duration ?? const Duration(seconds: 3),
      alignment: Alignment.topCenter,
      builder: (context, close) {
        final screenWidth = MediaQuery.of(context).size.width;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.all(16),
          width: screenWidth,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFF6743E), Color(0xFFD42525)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 1, color: Color(0xFFF0863A)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08101828),
                offset: Offset(0, 8),
                blurRadius: 8,
                spreadRadius: -4,
              ),
              BoxShadow(
                color: Color(0x14101828),
                offset: Offset(0, 20),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: Center(
            child: AppText(
              text: message,
              fontSize: 14.sp,
              color: AppColors.white,
            ),
          ),
        );
      },
    );
  }

  static void showSuccess({
    required String message,
    String? title,
    Duration? duration,
  }) {
    final context = _globalContext;
    if (context == null) {
      return;
    }

    toastification.showCustom(
      context: context,
      autoCloseDuration: duration ?? const Duration(seconds: 3),
      alignment: Alignment.topCenter,
      builder: (context, close) {
        final screenWidth = MediaQuery.of(context).size.width;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.all(16),
          width: screenWidth,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 1, color: Color(0xFF66BB6A)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08101828),
                offset: Offset(0, 8),
                blurRadius: 8,
                spreadRadius: -4,
              ),
              BoxShadow(
                color: Color(0x14101828),
                offset: Offset(0, 20),
                blurRadius: 24,
                spreadRadius: -4,
              ),
            ],
          ),
          child: Center(
            child: AppText(
              text: message,
              fontSize: 14.sp,
              color: AppColors.white,
            ),
          ),
        );
      },
    );
  }
}
