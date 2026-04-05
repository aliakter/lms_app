import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/features/filter/view/filter_view.dart';
import 'package:lms_app/features/main/controller/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        endDrawer: FilterView(),
        backgroundColor: Color(0xFFF9FAFB),
        body: controller.pages[controller.currentIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 7)],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: controller.currentIndex.value,
              selectedItemColor: Color(0xFF2563EB),
              unselectedItemColor: Color(0xFF858F9F),
              type: BottomNavigationBarType.fixed,
              onTap: controller.changePage,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.menu_book),
                  label: "Courses",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.people),
                  label: "Instructors",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.access_time),
                  label: "Activities",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: "Settings",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
