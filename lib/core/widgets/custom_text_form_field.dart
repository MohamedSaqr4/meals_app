import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.height,
    this.width,
    this.hintText,
    this.isPassword,
    this.suffixIcon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.maxlines,
  });
  final int? maxlines;
  final double? height;
  final double? width;
  final String? hintText;
  final bool? isPassword;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 327.w,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: height ?? 52.h,
        ),
        child: TextFormField(
          controller: controller,
          maxLines: maxlines ?? 1,
          validator: validator,
          keyboardType: keyboardType,
          //style copywith is the color of text in field
          style: AppTextStyles.subtitle.copyWith(color: AppColors.black),
          obscureText: isPassword ?? false,
          cursorColor: AppColors.primary,
          decoration: InputDecoration(
            hintText: hintText ?? '',
            hintStyle: AppTextStyles.subtitle,
            suffixIcon: suffixIcon,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 18.w, vertical: 18.h),
            filled:
                true, //taht means the field has a background color not default white and color is fill color
            fillColor: AppColors.white,
            //focused border is the border after the click on the field
            enabledBorder: _customBorder(const Color(0xffD6D6D6)),
            focusedBorder: _customBorder(AppColors.primary),
            errorBorder: _customBorder(AppColors.red),
            focusedErrorBorder: _customBorder(AppColors.red),
          ),
        ),
      ),
    );
  }
}

OutlineInputBorder _customBorder(Color color) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(8.r),
    borderSide: BorderSide(
      width: 1.w,
      color: color,
    ),
  );
}
