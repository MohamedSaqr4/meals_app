import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_text_styles.dart';
import 'package:food_app/core/widgets/custom_button.dart';
import 'package:food_app/core/widgets/custom_text_form_field.dart';
import 'package:food_app/core/widgets/spacer.dart';
import 'package:food_app/features/home/data/db/db_helper.dart';
import 'package:food_app/features/home/data/models/meal_model.dart';
import 'package:go_router/go_router.dart';

class AddMealView extends StatefulWidget {
  const AddMealView({super.key});
  @override
  State<AddMealView> createState() => _AddMealViewState();
}

class _AddMealViewState extends State<AddMealView> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController mealNameController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

   @override
     void dispose() {
    mealNameController.dispose();
    imageUrlController.dispose();
    rateController.dispose();
    timeController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          pinned: false,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 20.sp,
            ),
            onPressed: () {
              context.pop();
            },
          ),
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: true,
            title: Text(
              'Add Meal',
              style: AppTextStyles.black16w500.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HeightSpace(12),
                  Text(
                    'Meal Name',
                    style: AppTextStyles.black16w500.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                  HeightSpace(8.h),
                  CustomTextFormField(
                    controller: mealNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter meal name';
                      } else if (value.length < 3) {
                        return 'Meal name must be at least 3 characters long';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(12),
                  Text(
                    'image URL',
                    style: AppTextStyles.black16w500.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                  HeightSpace(8.h),
                  CustomTextFormField(
                    maxlines: 2,
                    controller: imageUrlController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter image URL';
                      }
                      final uri = Uri.tryParse(value);
                      if (uri == null ||
                          !uri.isAbsolute ||
                          !(uri.scheme == 'http' || uri.scheme == 'https')) {
                        return 'Please enter a valid URL';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(12),
                  Text(
                    'Rate',
                    style: AppTextStyles.black16w500.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                  HeightSpace(8.h),
                  CustomTextFormField(
                    controller: rateController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter rate';
                      } else if (double.tryParse(value) == null ||
                          double.parse(value) < 0 ||
                          double.parse(value) > 5) {
                        return 'Rate must be a number between 0 and 5';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(12),
                  Text(
                    'Time',
                    style: AppTextStyles.black16w500.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                  HeightSpace(8.h),
                  CustomTextFormField(
                    controller: timeController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter cook time';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(12),
                  Text(
                    'Description',
                    style: AppTextStyles.black16w500.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                  HeightSpace(8.h),
                  CustomTextFormField(
                    controller: descriptionController,
                    maxlines: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter description';
                      }
                      return null;
                    },
                  ),
                  const HeightSpace(70),
                  CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        DatabaseHelper db = DatabaseHelper.instance;
                        db
                            .insertMeal(
                              Meal(
                                name: mealNameController.text,
                                description: descriptionController.text,
                                imageUrl: imageUrlController.text,
                                rate: double.parse(rateController.text),
                                cookTime: timeController.text,
                              ),
                            )
                            .then(
                              (value) => context.pop(true),
                            );

                        ;
                      }
                    },
                    text: 'Add Meal',
                  ),
                  const HeightSpace(20)
                ],
              ),
            ),
          ),
        )
      ],
    ));
  }
}
