import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:lms_app/features/onboarding/data/onboarding_data.dart';

class OnboardingController extends GetxController {
  var currentPage = 0.obs;
  final PageController pageController = PageController();
  final onboardingData = OnboardingData.getData();

  void changePage(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < onboardingData.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }
}
