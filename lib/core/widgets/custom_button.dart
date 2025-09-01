import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.text,
    this.textColor,
    this.onPressed,
    this.buttonColor,
    this.width,
    this.height,
    this.borderRadius,
    this.borderSideColor,
  });
  final String? text;
  final Color? textColor;
  final VoidCallback? onPressed;
  final Color? buttonColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Color? borderSideColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor ?? AppColors.primary,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1.w,
              color: borderSideColor ?? AppColors.primary,
            ),
            borderRadius: BorderRadius.circular(borderRadius ?? 100.r),
          ),
          fixedSize: Size(width ?? 331.w, height ?? 56.h)),
      child: Text(
        text ?? '',
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
