import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/features/home/view/home_view.dart';

class MainController extends GetxController {
  var currentIndex = 0.obs;

  final pages = [
    HomeView(),
    Center(child: Text("Courses")),
    Center(child: Text("Instructors")),
    Center(child: Text("Activities")),
    Center(child: Text("Settings")),
  ];

  void changePage(int index) {
    currentIndex.value = index;
  }
}