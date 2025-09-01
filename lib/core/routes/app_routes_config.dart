import 'package:food_app/core/routes/app_routes.dart';
import 'package:food_app/features/add%20_meals/presentation/view/add_meal_view.dart';
import 'package:food_app/features/home/data/models/meal_model.dart';
import 'package:food_app/features/home/presentation/views/home_view.dart';
import 'package:food_app/features/meal_details/presentation/view/meal_details_view.dart';
import 'package:food_app/features/onboarding/presentation/view/onboarding_view.dart';
import 'package:food_app/features/onboarding/presentation/view/service/on_boarding_service.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation:
      OnboardingService.isFirstLaunch() ? AppRoutes.onboarding : AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingView(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) =>const HomeView(),
    ),
    GoRoute(
      path: AppRoutes.addMeal,
      builder: (context, state) => const AddMealView(),
    ),
    GoRoute(
      path: AppRoutes.mealDetails,
      builder: (context, state) {
        final meal = state.extra as Meal;
        return MealDetailsView(meal: meal);
      },
    ),
  ],
);
