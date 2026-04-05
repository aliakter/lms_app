import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/error_dialog.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var email = ''.obs;
  var password = ''.obs;
  var isPasswordVisible = false.obs;
  var isLoading = false.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void login() {
    emailError.value = '';
    passwordError.value = '';

    if (email.value.isEmpty) {
      emailError.value = "The email you've entered is incorrect.";
      return;
    }

    if (password.value.isEmpty) {
      passwordError.value = "The password you've entered is incorrect.";
      return;
    }

    if (email.value != "test@gmail.com") {
      showNoAccountDialog();
      return;
    }
  }

  void showNoAccountDialog() {
    Get.dialog(ErrorDialog());
  }
}
