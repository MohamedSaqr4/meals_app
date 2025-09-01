import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_themes.dart';
import 'package:food_app/core/routes/app_routes_config.dart';
import 'package:food_app/features/onboarding/presentation/view/service/on_boarding_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await OnboardingService.initialize();
  runApp(const ProviderScope(child: FoodApp()));
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: AppThemes.lightTheme,
          title: 'Food App',
          routerConfig: appRouter,
        );
      },
    );
  }
}
