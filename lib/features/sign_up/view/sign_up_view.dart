import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/custom_widgets/custom_textfield.dart';
import 'package:lms_app/features/sign_up/controller/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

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
                "Sign Up",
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
                        controller: controller.fullNameController,
                        hint: "Full Name",
                        textInputAction: TextInputAction.next,
                        onChanged: (v) => controller.fullName.value = v,
                        errorText: controller.fullNameError.value.isEmpty
                            ? null
                            : controller.fullNameError.value,
                      ),
                    ),
                    SizedBox(height: 16),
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
                    Obx(
                      () => CustomTextField(
                        controller: controller.phoneController,
                        hint: "1784652535",
                        textInputAction: TextInputAction.next,
                        onChanged: (v) => controller.fullName.value = v,
                        errorText: controller.fullNameError.value.isEmpty
                            ? null
                            : controller.fullNameError.value,
                        prefixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(width: 16),
                            Image.asset("assets/images/flag.png", height: 20),
                            SizedBox(width: 8),
                            Text("+880", style: TextStyle(color: Color(0xFF5E6470))),
                            Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xFF5E6470)),
                            SizedBox(width: 8),
                            Container(
                              height: 30,
                              width: 1,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 8),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Obx(
                      () => CustomTextField(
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
                      ),
                    ),
                    SizedBox(height: 10),
                    Obx(
                      () => Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => controller.isChecked.toggle(),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: controller.isChecked.value,
                                onChanged: controller.toggleCheckbox,
                                activeColor: Color(0xFF2563EB),
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              ),
                              Flexible(
                                child: Text.rich(
                                  TextSpan(
                                    text:
                                        "By registering, I confirm that I accept ShowMe’s ",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF6C757D),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: "Terms & Conditions",
                                        style: TextStyle(
                                          color: Color(0xFF6C757D),
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      TextSpan(
                                        text: ", and ",
                                        style: TextStyle(
                                          color: Color(0xFF6C757D),
                                        ),
                                      ),
                                      TextSpan(
                                        text: "Privacy Policy",
                                        style: TextStyle(
                                          color: Color(0xFF6C757D),
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 64),
              CustomButton(
                onPressed: controller.signUp,
                text: "Sign Up",
                color: Color(0xFF2563EB),
                textColor: Colors.white,
                image: "",
              ),
              SizedBox(height: 80),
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
