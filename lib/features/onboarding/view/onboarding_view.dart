import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/features/onboarding/controller/onboarding_controller.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 14, right: 14),
                child: TextButton(
                  onPressed: () {
                    Get.offAllNamed(AppRoutes.role);
                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(217, 236, 255, 1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Skip",
                    style: TextStyle(
                      color: Color(0xFF245fe3),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                itemCount: controller.onboardingData.length,
                onPageChanged: controller.changePage,
                itemBuilder: (context, index) {
                  final item = controller.onboardingData[index];

                  return Column(
                    children: [
                      const SizedBox(height: 20),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Image.asset(item.image, fit: BoxFit.contain),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                            color: Color.fromRGBO(37, 99, 235, 1),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 60),
                        child: Center(
                          child: Text(
                            item.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Color.fromRGBO(124, 124, 124, 1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
              child: Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(),
                    Container(),
                    Row(
                      children: List.generate(
                        controller.onboardingData.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 6),
                          height: 8,
                          width: controller.currentPage.value == index ? 36 : 8,
                          decoration: BoxDecoration(
                            color: controller.currentPage.value == index
                                ? const Color.fromRGBO(37, 99, 235, 1)
                                : const Color.fromRGBO(177, 215, 255, 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (controller.currentPage.value == controller.onboardingData.length - 1) {
                          Get.offAllNamed(AppRoutes.role);
                        } else {
                          controller.nextPage();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(2),
                        shape: const CircleBorder(),
                        backgroundColor: Colors.white,
                        elevation: 0,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromRGBO(21, 56, 133, 1),
                              Color.fromRGBO(37, 99, 235, 1),
                            ],
                          ),
                        ),
                        child: Container(
                          height: 58,
                          width: 58,
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.fromRGBO(21, 56, 133, 1),
                                  Color.fromRGBO(37, 99, 235, 1),
                                  Color.fromRGBO(21, 56, 133, 1)
                                ],
                              ),
                            ),
                            child: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
