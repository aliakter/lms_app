import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';

class SignUpController extends GetxController {
  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var passwordController = TextEditingController();
  var isChecked = false.obs;

  void toggleCheckbox(bool? value) {
    isChecked.value = value ?? false;
  }

  var fullName = ''.obs;
  var email = ''.obs;
  var password = ''.obs;
  var isPasswordVisible = false.obs;
  var isLoading = false.obs;
  var fullNameError = ''.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void signUp() {
    emailError.value = '';
    passwordError.value = '';
    fullNameError.value = '';

    Get.toNamed(AppRoutes.verifyOtp);

    if (fullName.value.isEmpty) {
      fullNameError.value = "The name you've entered is incorrect.";
      return;
    }

    if (email.value.isEmpty) {
      emailError.value = "The email you've entered is incorrect.";
      return;
    }

    if (password.value.isEmpty) {
      passwordError.value = "The password you've entered is incorrect.";
      return;
    }

    if (email.value != "test@gmail.com") {
      return;
    }
  }
}
