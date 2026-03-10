import 'package:get/get.dart';

import '../../features/auth/controller/account_controller.dart';
import '../../features/auth/controller/auth_controller.dart';
import '../../features/auth/controller/user_controller.dart';


class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<WayaQuickAuthController>(WayaQuickAuthController(), permanent: true);
    Get.put<UserController>(UserController(), permanent: true);
    Get.put<BankController>(BankController(), permanent: true);
    
   

  }
}