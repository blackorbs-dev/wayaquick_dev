// ignore_for_file: avoid_print
import 'package:get/get.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/settlements/model/settlement_model.dart';
import 'package:wayaquick/features/settlements/services/settlement_service.dart';

class SettlementController extends GetxController with BaseController {
  final SettlementService _settlementService = SettlementService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var settleList = <SettlementModel>[].obs;
  var newList = <SettlementModel>[].obs;
  var emptyMessage = 'No transaction record available'.obs;

  String? totalWithdrawal;
  String? walletBalance;

  void getWithdrawalRecord() {
    isListLoading(true);
    _settlementService.getTotalWithdrawal().then((value) {
      print(value['data']['Total Withdrawal']);
      totalWithdrawal = value['data']['Total Withdrawal'];
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void getWalletRecord() {
    isListLoading(true);
    _settlementService.getWalletBalance().then((value) {
      print(value['data']['balance']);
      totalWithdrawal = value['data']['balance'].toString();
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void getAllTransaction() {
    isListLoading(true);
    _settlementService.getAllSettlements().then((value) {
      print(value['data']['content']);
      var trans = List<SettlementModel>.from((value['data']['content']).map((x) => SettlementModel.fromMap(x)));
      settleList.value = trans;
      print(settleList.length);
      print('hello');
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }
}
