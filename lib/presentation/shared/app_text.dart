import 'package:bravoo/presentation/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final TextAlign? textAlign;
  final String text;
  final Color? color;
  final FontWeight? weight;
  final double? fontSize;
  final TextStyle? style;

  const AppText({
    super.key,
    this.textAlign,
    required this.text,
    this.color,
    this.weight,
    this.fontSize,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style:
          style ??
          TextStyle(
            color: color ?? AppColors.defaultText,
            fontWeight: weight ?? FontWeight.w400,
            fontSize: fontSize,
          ),
          
    );
  }
}
