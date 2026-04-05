import 'package:get/get.dart';
import 'package:lms_app/features/filter/controller/filter_controller.dart';

class FilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FilterController());
  }
}