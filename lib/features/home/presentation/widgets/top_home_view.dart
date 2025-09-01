import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_assets.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';

class TopHomeView extends StatelessWidget {
  const TopHomeView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          height: 270.h,
          width: double.infinity,
          AppAssets.foodExample,
          fit: BoxFit.cover,
        ),
        Positioned(
          left: 20.w,
          bottom: 30.h,
          top: 30.h,
          child: Container(
            padding: EdgeInsets.all(8.sp),
            height: 180.h,
            width: 194.w,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(48.r),
            ),
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Text('Welcome Add A New Recipe',
                  textAlign: TextAlign.start,
                  style: AppTextStyles.onboardingTitle),
            ),
          ),
        ),
      ],
    );
  }
}
