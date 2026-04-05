import 'package:get/get.dart';

class RoleController extends GetxController {
  RxnInt selectedRole = RxnInt();

  void selectRole(int role) {
    selectedRole.value = role;
  }
}