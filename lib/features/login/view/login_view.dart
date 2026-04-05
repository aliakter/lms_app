import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/custom_widgets/custom_textfield.dart';
import 'package:lms_app/features/login/controller/login_controller.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 150),
              Text(
                "Log in With Email",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C3E50),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Hello there, log in with your information",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF5E6470),
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Obx(
                      () => CustomTextField(
                        controller: controller.emailController,
                        hint: "Email address",
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        onChanged: (v) => controller.email.value = v,
                        errorText: controller.emailError.value.isEmpty
                            ? null
                            : controller.emailError.value,
                      ),
                    ),
                    SizedBox(height: 16),
                    Obx(() => CustomTextField(
                      controller: controller.passwordController,
                      hint: "Password",
                      obscureText: !controller.isPasswordVisible.value,
                      onChanged: (v) => controller.password.value = v,
                      errorText: controller.passwordError.value,
                      suffixIcon: IconButton(
                        icon: Icon(
                          controller.isPasswordVisible.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: controller.togglePassword,
                      ),
                    )),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "Forgot password?",
                        style: TextStyle(color: Color(0xFF6C757D), fontSize: 14, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 64),
              CustomButton(
                onPressed: controller.login,
                text: "Log In",
                color: Color(0xFF2563EB),
                textColor: Colors.white,
                image: "",
              ),
              SizedBox(height: 16),
              CustomButton(
                onPressed: () {},
                text: "Continue with Google",
                color: Colors.white,
                textColor: Color(0xFF5E6470),
                image: "assets/images/google.png",
              ),
              SizedBox(height: 150),
              Text.rich(
                TextSpan(
                  text: "Don’t have an account? ",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6C757D),
                  ),
                  children: [
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        color: Color(0xFF3C68BE),
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.toNamed(AppRoutes.signUp);
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
