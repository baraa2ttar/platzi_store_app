import 'package:get/get.dart';

import '../core/class/crud.dart';
import '../view/home/home_controller/home_controller.dart';

class InitialBinding  extends Bindings{
  @override
  void dependencies() {
    Get.put(Crud());
   // Get.put(HomeController());
    // TODO: implement dependencies
  }

}
