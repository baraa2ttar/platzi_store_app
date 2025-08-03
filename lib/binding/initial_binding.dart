import 'package:get/get.dart';

import '../core/class/crud.dart';

import '../view/login_page/Login_controller/Auth_controller.dart';
import '../view/profile_page/profile_controller.dart';
import '../view/product_details_page/product_details_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(AuthController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => ProductDetailsController());
    // TODO: implement dependencies
  }
}
