import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:google_fonts/google_fonts.dart';

class AppTextFormField extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final String? hint;
  final TextEditingController? ctrl;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool autofocus;
  final List<TextInputFormatter>? formatter;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLength;
  final EdgeInsets? padding;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final bool obscure;
  final bool fill;
  final Color? fillColor;
  final Color focusedColor;
  final Function(String)? onFieldSubmitted;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final InputBorder? focusedBorder;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextFormField({
    super.key,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.hint,
    this.ctrl,
    this.readOnly = false,
    this.onTap,
    this.autofocus = false,
    this.formatter,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLength = 50,
    this.padding,
    this.focusNode,
    this.validator,
    this.obscure = false,
    this.fill = false,
    this.fillColor,
    this.focusedColor = Colors.grey,
    this.onFieldSubmitted,
    this.textInputAction,
    this.maxLines = 1,
    this.hintStyle,
    this.style,
    this.focusedBorder,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      textInputAction: textInputAction,
      cursorColor: AppColors.defaultText,
      obscureText: obscure,
      controller: ctrl ?? TextEditingController(),
      onChanged: onChanged,
      keyboardType: keyboardType,
      textCapitalization: TextCapitalization.sentences,
      maxLength: maxLength,
      maxLengthEnforcement: MaxLengthEnforcement.enforced,
      autofocus: autofocus,
      focusNode: focusNode,
      readOnly: readOnly,
      validator: validator,
      onFieldSubmitted: onFieldSubmitted,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        filled: fill,
        fillColor: fillColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.gray300),
          borderRadius: BorderRadius.circular(16.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.gray300),
          borderRadius: BorderRadius.circular(16.r),
        ),
        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: focusedColor),
              borderRadius: BorderRadius.circular(16.r),
            ),
        suffixIcon: suffixIcon,
        hintText: hint,
        hintStyle:
            hintStyle ??
            GoogleFonts.dmSans(
              fontSize: 16.sp,
              // height: 24 / 16,
              fontWeight: FontWeight.w400,
              color: AppColors.gray500,
            ),
        counter: const SizedBox.shrink(),
      ),
      onTap: onTap,
      style:
          style ??
          GoogleFonts.dmSans(
            fontSize: 16.sp,
            height: 24 / 16,
            fontWeight: FontWeight.w400,
            color: AppColors.defaultText,
          ),
    );
  }
}
