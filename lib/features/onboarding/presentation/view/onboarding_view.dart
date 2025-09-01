import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:food_app/core/styles/app_assets.dart';
import 'package:food_app/core/styles/app_colors.dart';
import 'package:food_app/core/styles/app_text_styles.dart';
import 'package:food_app/core/routes/app_routes.dart';
import 'package:food_app/core/widgets/spacer.dart';
import 'package:food_app/features/onboarding/presentation/view/service/on_boarding_service.dart';
import 'package:food_app/features/onboarding/presentation/view/service/onboarding_items_list.dart';
import 'package:go_router/go_router.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int currentIndex = 0;
  final CarouselSliderController _carouselController =
      CarouselSliderController();

  void _goToHome() async {
    await OnboardingService.setFirstLaunchDone();
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(
              child: Image(
                image: AssetImage(AppAssets.onboarding),
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              left: 32.w,
              right: 32.w,
              bottom: 16.h,
              child: Container(
                width: 311.w,
                height: 400.h,
                padding: EdgeInsets.all(32.sp),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(48.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildCarousel(),
                    SizedBox(height: 16.h),
                    _buildDotsIndicator(),
                    const Spacer(),
                    _buildBottomButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarousel() {
    return CarouselSlider(
      carouselController: _carouselController,
      options: CarouselOptions(
        enableInfiniteScroll: false,
        viewportFraction: 1.0,
        height: 220.h,
        onPageChanged: (index, reason) {
          setState(() => currentIndex = index);
        },
      ),
      items: List.generate(OnboardingItemsList.titles.length, (index) {
        return Column(
          children: [
            Text(
              OnboardingItemsList.titles[index],
              style: AppTextStyles.onboardingTitle,
              textAlign: TextAlign.center,
            ),
            const HeightSpace(16),
            Text(
              OnboardingItemsList.subTitles[index],
              style: AppTextStyles.subtitle,
              textAlign: TextAlign.center,
            ),
          ],
        );
      }),
    );
  }

  Widget _buildDotsIndicator() {
    return DotsIndicator(
      dotsCount: OnboardingItemsList.titles.length,
      position: currentIndex.toDouble(),
      onTap: (index) {
        setState(() {
          currentIndex = index;
          _carouselController.animateToPage(index);
        });
      },
      decorator: DotsDecorator(
        size: Size(24.w, 6.h),
        activeSize: Size(24.w, 6.h),
        activeColor: AppColors.white,
        color: AppColors.lightGray,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
        activeShape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
      ),
    );
  }

  Widget _buildBottomButton() {
    if (currentIndex < OnboardingItemsList.titles.length - 1) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTextButton('Skip', _goToHome),
          _buildTextButton('Next', () => _carouselController.nextPage()),
        ],
      );
    }
    return InkWell(
      onTap: _goToHome,
      child: Container(
        width: 62.w,
        height: 62.h,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.white,
        ),
        child: Icon(
          Icons.arrow_forward,
          size: 24.sp,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildTextButton(String text, VoidCallback onTap) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        text,
        style: AppTextStyles.subtitle.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
