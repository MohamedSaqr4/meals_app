import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';
import 'package:food_app/core/widgets/spacer.dart';
import 'package:food_app/features/home/data/models/meal_model.dart';
import 'package:go_router/go_router.dart';

class MealDetailsView extends StatelessWidget {
  const MealDetailsView({super.key, required this.meal});
  final Meal meal;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0.sp),
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: CachedNetworkImage(
                        imageUrl: meal.imageUrl,
                        height: 327.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.primary),
                        ),
                        errorWidget: (context, url, error) {
                          return Container(
                            height: 327,
                            width: double.infinity,
                            color: Colors.grey[300],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.error_outline,
                                    color: AppColors.gray, size: 32),
                                SizedBox(height: 6),
                                Text(
                                  "Image not found",
                                  style: TextStyle(
                                      color: AppColors.red, fontSize: 12),
                                ),
                              ],
                            ),
                          );
                        },
                        httpHeaders: const {
                          'User-Agent':
                              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
                        },
                      )),
                ),
                Positioned(
                  top: 20,
                  left: 15,
                  child: Container(
                    height: 40.h,
                    width: 40.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2)),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: AppColors.white,
                      ),
                      onPressed: () {
                        context.pop();
                      },
                    ),
                  ),
                ),
              ],
            ),
            const HeightSpace(16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal.name,
                    style: AppTextStyles.subtitle
                        .copyWith(color: AppColors.black, fontSize: 24.sp),
                  ),
                  const HeightSpace(8),
                  Container(
                    height: 36.h,
                    padding: EdgeInsets.all(8.sp),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.09),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.timelapse_rounded,
                            color: AppColors.primary, size: 16.sp),
                        const WidthSpace(8),
                        Text(
                          meal.cookTime,
                          style: AppTextStyles.subtitle
                              .copyWith(color: AppColors.gray),
                        ),
                        const Spacer(),
                        Icon(Icons.star, color: AppColors.primary, size: 16.sp),
                        const WidthSpace(8),
                        Text(
                          meal.rate.toString(),
                          style: AppTextStyles.subtitle
                              .copyWith(color: AppColors.gray),
                        ),
                      ],
                    ),
                  ),
                  const HeightSpace(27),
                  Divider(color: const Color(0xffEDEDED), height: 2.h),
                  const HeightSpace(24),
                  Text(
                    'Description',
                    style: AppTextStyles.black16w500.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const HeightSpace(12),
                  Text(
                    meal.description,
                    style:
                        AppTextStyles.subtitle.copyWith(color: AppColors.gray),
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
