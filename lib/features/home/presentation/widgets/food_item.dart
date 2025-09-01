import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';
import 'package:food_app/core/widgets/error_widger.dart';
import 'package:food_app/core/widgets/spacer.dart';

class FoodItem extends StatelessWidget {
  const FoodItem({
    super.key,
    required this.imageUrl,
    required this.rating,
    required this.foodName,
    required this.cookTime,
    required this.onTap,
  });

  final String imageUrl;
  final double rating;
  final String foodName;
  final String cookTime;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Container(
        height: 176.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Builder(
                  builder: (context) {
                    if (imageUrl.isEmpty) {
                      return buildErrorImage();
                    }
                    try {
                      return CachedNetworkImage(
                        imageUrl: imageUrl,
                        height: 106.h,
                        width: 137.w,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.primary),
                        ),
                        errorWidget: (context, url, error) {
                          return buildErrorImage();
                        },
                        httpHeaders: const {
                          'User-Agent':
                              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
                        },
                      );
                    } catch (e) {
                      debugPrint("Image load crashed: $e");
                      return buildErrorImage();
                    }
                  },
                ),
              ),
              const HeightSpace(8),
              Text(
                foodName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.black16w500,
              ),
              Expanded(
                child: Row(
                  children: [
                    Icon(Icons.star, color: AppColors.primary, size: 16.sp),
                    const WidthSpace(3),
                    Text(
                      rating.toString(),
                      style: AppTextStyles.black16w500.copyWith(fontSize: 12),
                    ),
                    const Spacer(),
                    Icon(Icons.timelapse_rounded,
                        color: AppColors.primary, size: 16.sp),
                    const WidthSpace(2),
                    Text(
                      cookTime,
                      style: AppTextStyles.black16w500.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
