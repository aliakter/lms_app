import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 6),
            CircleAvatar(radius: 30, backgroundColor: Color(0xFFB9C2DB)),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Text(
                "Sorry, there is no account with this email.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFEF4444),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 12),
            Text(
              "Create an account to continue",
              style: TextStyle(color: Color(0xFF5E6470)),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: () {
                      Get.back();
                    },
                    text: "Back",
                    color: Colors.white,
                    textColor: Color(0xFF5E6470),
                    image: "",
                    padding: EdgeInsets.all(0),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: CustomButton(
                    onPressed: () {},
                    text: "Create Account",
                    color: Color(0xFF2563EB),
                    textColor: Colors.white,
                    image: "",
                    padding: EdgeInsets.all(0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
