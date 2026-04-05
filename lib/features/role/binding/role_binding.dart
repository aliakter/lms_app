import 'package:get/get.dart';
import 'package:lms_app/features/role/controller/role_controller.dart';

class RoleBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RoleController());
  }
}