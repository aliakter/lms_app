import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/features/role/controller/role_controller.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';

class RoleView extends GetView<RoleController> {
  const RoleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Center(
                child: Text(
                  "Choose Your Role",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Color(0xFF161C24)),
                ),
              ),
              SizedBox(height: 160),
              Text(
                "Select how you want to use the app",
                style: TextStyle(fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20),
              roleCard(
                title: "Student",
                subtitle: "Browse courses, learn new skills",
                icon: Icons.menu_book,
                value: 0,
                color: Color(0xFF2563EB),
              ),
              SizedBox(height: 12),
              roleCard(
                title: "Instructor",
                subtitle: "Create courses, teach students, and earn",
                icon: Icons.person,
                value: 1,
                color: Colors.green,
              ),
              SizedBox(height: 160),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: Obx(() => ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: controller.selectedRole.value != null ? Color(0xFF2563EB)  : Color(0xFFB1D7FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    if (controller.selectedRole.value != null) {
                      Get.offAllNamed(AppRoutes.welcome);
                    }
                  },
                  child: Text("Continue", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                )),
              ),
              SizedBox(height: 16),
              Obx(() => Center(
                child: Text(
                  "Decide later",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: controller.selectedRole.value != null
                        ? Color(0xFF919EAB)
                        : Color(0xFF454F5B),
                  ),
                ),
              ),),
              SizedBox(height: 48),
              Center(
                child: Text.rich(
                  TextSpan(
                    text: "Already have an account? ",
                    style: TextStyle(color: Color(0xFF454F5B)),
                    children: [
                      TextSpan(
                        text: "Log In",
                        style: TextStyle(
                          color: Color(0xFF454F5B),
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
    );
  }

  Widget roleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required int value,
    required Color color,
  }) {
    return Obx(() {
      bool isSelected = controller.selectedRole.value == value;

      return GestureDetector(
        onTap: () => controller.selectRole(value),
        child: Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFE0F0FF) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 0.5, color: color),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFFB1D7FF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.blue),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Color(0xFF637381)),
                    ),
                  ],
                ),
              ),
              if (isSelected) Icon(Icons.check, color: Colors.green, fontWeight: FontWeight.w600),
            ],
          ),
        ),
      );
    });
  }
}
