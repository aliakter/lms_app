import 'package:get/get.dart';
import 'package:lms_app/features/filter/controller/filter_controller.dart';
import 'package:lms_app/features/home/controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => FilterController());
  }
}