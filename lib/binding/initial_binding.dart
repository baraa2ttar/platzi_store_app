import 'package:get/get.dart';

import '../core/class/crud.dart';

import '../view/login_page/Login_controller/Auth_controller.dart';


class InitialBinding  extends Bindings{
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(AuthController());
    // TODO: implement dependencies
  }

}
