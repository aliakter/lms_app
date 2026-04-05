import 'package:get/get.dart';
import 'package:lms_app/features/filter/controller/filter_controller.dart';
import 'package:lms_app/features/home/controller/home_controller.dart';
import 'package:lms_app/features/main/controller/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => FilterController());
  }
}