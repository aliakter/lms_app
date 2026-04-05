import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/features/verify_otp/controller/verify_otp_controller.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';
import 'package:pinput/pinput.dart';

class VerifyOtpView extends GetView<VerifyOtpController> {
  const VerifyOtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Colors.blue, width: 2),
    );

    final submittedPinTheme = defaultPinTheme.copyDecorationWith(
      color: Colors.grey.shade100,
    );

    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 100),
              Text(
                "Verify OTP",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Enter the OTP code sent to khaled123@...",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF5E6470),
                ),
              ),
              SizedBox(height: 54),
              Center(
                child: Pinput(
                  length: 6,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  showCursor: true,
                  onChanged: controller.updateOTP,
                  onCompleted: (pin) {
                    print("Completed OTP: $pin");
                    // ✅ Navigate or verify OTP here
                  },
                ),
              ),
              SizedBox(height: 24),
              Text.rich(
                TextSpan(
                  text: "Didn’t receive it? Try again ",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6C757D),
                  ),
                  children: [
                    TextSpan(
                      text: "Resend OTP",
                      style: TextStyle(
                        color: Color(0xFF6C757D),
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 90),
              CustomButton(
                onPressed: () {
                  Get.offAllNamed(AppRoutes.signUpSuccess);
                },
                text: "Next",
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
