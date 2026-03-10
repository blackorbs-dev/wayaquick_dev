import 'package:get/get.dart';
import 'package:wayaquick/features/auth/model/login_model.dart';
import 'package:wayaquick/features/auth/services/local_storage.dart';

class UserController extends GetxController {
  final Rx<LoginModel> _userModel = LoginModel().obs;
  RxBool isLoading = false.obs;
  // final introdata = GetStorage();
  LoginModel get user {
    return _userModel.value;
  }

  set user(LoginModel value) => _userModel.value = value;

  Future<LoginModel> getUserInfo() async {
    LoginModel userr = LoginModel();
    LoginModel getinfo = await RememberUserData.getLocalUserData();
    _userModel.value = getinfo;
    userr = getinfo;
    print('usermodel is ${userr.user?.firstName}');
    return userr;
  }

  void clear() {
    _userModel.value = LoginModel();
    isLoading.value = false;
  }
}
