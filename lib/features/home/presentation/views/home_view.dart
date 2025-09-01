import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';
import 'package:food_app/core/routes/app_routes.dart';
import 'package:food_app/core/widgets/spacer.dart';
import 'package:food_app/features/home/data/models/meal_model.dart';
import 'package:food_app/features/home/data/repos/meals_provider.dart';
import 'package:food_app/features/home/presentation/widgets/food_item.dart';
import 'package:food_app/features/home/presentation/widgets/top_home_view.dart';
import 'package:go_router/go_router.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealsAsync = ref.watch(mealsProvider);
    return SafeArea(
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TopHomeView(),
                  const HeightSpace(25),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Text(
                      'Your Food',
                      style: AppTextStyles.black16w500.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const HeightSpace(25),
                ],
              ),
            ),
            mealsAsync.when(
              loading: () => const SliverToBoxAdapter(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => SliverToBoxAdapter(
                child: Center(child: Text('Error: $error')),
              ),
              data: (meals) {
                if (meals.isEmpty) {
                  return SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.4,
                      child: Center(
                        child: Text(
                          'No meals available',
                          style: AppTextStyles.black16w500.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                }//esle
                return SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    childCount: meals.length,
                    (context, index) {
                      Meal meal = meals[index];
                      return FoodItem(
                        imageUrl: meal.imageUrl,
                        rating: meal.rate,
                        foodName: meal.name,
                        cookTime: meal.cookTime,
                        onTap: () {
                          context.push(
                            AppRoutes.mealDetails,
                            extra: meal,
                          );
                        },
                      );
                    },
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20.w,
                    mainAxisSpacing: 25.h,
                  ),
                );
              },
            ),
          ],
        ),
        floatingActionButton: CircleAvatar(
          radius: 31.r,
          backgroundColor: AppColors.primary,
          child: FloatingActionButton(
            onPressed: () async {
              final result = await context.push(AppRoutes.addMeal);
              if (result == true) {
                ref.invalidate(mealsProvider);
              }
            },
            backgroundColor: Colors.white,
            child: Icon(
              Icons.add,
              color: AppColors.primary,
              size: 35.sp,
            ),
          ),
        ),
      ),
    );
  }
}
