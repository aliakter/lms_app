import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import '../../../routes/app_routes/app_routes.dart';

class SignUpSuccessView extends StatelessWidget {
  const SignUpSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 240),
              Image.asset("assets/images/success.png", height: 74, width: 74),
              SizedBox(height: 24),
              Text(
                "Verification Success!",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Your account has been verified",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF6C757D),
                ),
              ),
              SizedBox(height: 40),
              CustomButton(
                onPressed: () {
                  Get.offAllNamed(AppRoutes.main);
                },
                text: "Go to Home",
                color: Color(0xFF2563EB),
                textColor: Colors.white,
                image: "",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
