import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';

class SignUpGetStartedView extends StatelessWidget {
  const SignUpGetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 14, right: 14),
                child: TextButton(
                  onPressed: () {
                    Get.toNamed(AppRoutes.signUp);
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
            SizedBox(height: 20),
            Image.asset("assets/images/cap.png", height: 82, width: 66),
            SizedBox(height: 50),
            Text(
              "Let’s Get Started",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10),
            Text(
              "Hello there, how would you like to continue",
              style: TextStyle(color: Color(0xFF5E6470), fontSize: 14, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 40),
            CustomButton(
              onPressed: () {},
              text: "Continue with Google",
              color: Colors.white,
              textColor: Color(0xFF5E6470),
              image: "assets/images/google.png",
            ),
            SizedBox(height: 16),
            CustomButton(
              onPressed: () {},
              text: "Continue with Apple",
              color: Colors.white,
              textColor: Color(0xFF5E6470),
              image: "assets/images/apple.png",
            ),
            SizedBox(height: 24),
            Text("Or", style: TextStyle(color: Color(0xFF777777), fontWeight: FontWeight.w500, fontSize: 16)),
            SizedBox(height: 24),
            CustomButton(
              onPressed: () => Get.toNamed(AppRoutes.signUp),
              text: "Sign up With Email",
              color: Color(0xFF2563EB),
              textColor: Colors.white,
              image: "",
            ),
            SizedBox(height: 150),
            Text.rich(
              TextSpan(
                text: "Don’t have an account? ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Color(0xFF6C757D)),
                children: [
                  TextSpan(
                    text: "Log In",
                    style: TextStyle(color: Color(0xFF3C68BE), fontWeight: FontWeight.w600),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Get.toNamed(AppRoutes.login);
                      },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
