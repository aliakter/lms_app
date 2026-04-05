import 'package:get/get.dart';

class VerifyOtpController extends GetxController {
  var otp = ''.obs;

  void updateOTP(String value) {
    otp.value = value;
  }
}