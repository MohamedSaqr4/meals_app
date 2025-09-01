import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';

Widget buildErrorImage() {
  return Container(
    height: 106.h,
    width: 137.w,
    color: Colors.grey[300],
    child: const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, color: AppColors.gray, size: 32),
          SizedBox(height: 6),
          Text(
            "Image not found",
            style: TextStyle(color: AppColors.red, fontSize: 12),
          ),
        ],
      ),
    ),
  );
}
