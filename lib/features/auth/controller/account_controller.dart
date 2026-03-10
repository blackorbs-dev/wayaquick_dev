import 'package:get/get.dart';
import 'package:wayaquick/features/auth/model/bank_account_model.dart';

class BankController extends GetxController {
  final Rx<BankAccountModel> _bankModel = BankAccountModel().obs;
  RxBool isLoading = false.obs;

  BankAccountModel get userBank => _bankModel.value;

  set userBank(BankAccountModel value) => _bankModel.value = value;

  void clear() {
    _bankModel.value = BankAccountModel();
    isLoading.value = false;
  }
}
