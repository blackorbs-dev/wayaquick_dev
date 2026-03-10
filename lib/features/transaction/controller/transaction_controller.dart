// ignore_for_file: avoid_print
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';
import 'package:wayaquick/features/transaction/model/withdrawal_model.dart';
import 'package:wayaquick/features/transaction/services/transaction_services.dart';

class TransactionController extends GetxController with BaseController {
  final introdata = GetStorage();
  final TransactionService _transactionService = TransactionService();
  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var transList = <TransactionModel>[].obs;
  var newList = <TransactionModel>[].obs;
  var emptyMessage = 'No transaction record available'.obs;
  var withdrawalList = <WithdrawalModel>[].obs;
  var newWithdrawalList = <WithdrawalModel>[].obs;

  // string obs
  ///list obs

  String? grossRevenue;
  String? totalRevenue;
  String? netRevenue;
  String? lastSettlement;
  String? nextSettlement;
  String? lastSettlementDate;
  String? nextSettlementDate;
  String? commision;

  String? _startDate;
  String? _endDate;

  String? get startDate => _startDate;
  String? get endDate => _endDate;

  String? totalWithdrawal;
  String? walletBalance;

  void getWithdrawalRecord() {
    isListLoading(true);
    _transactionService.getTotalWithdrawal().then((value) {
      print(value['data']['totalPayout']);
      totalWithdrawal = value['data']['totalPayout'].toString();
      print(totalWithdrawal);
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void getWalletRecord() {
    isListLoading(true);
    _transactionService.getWalletBalance().then((value) {
      print(value['data']['accountBalance']);
      walletBalance = value['data']['accountBalance'].toString();
      isListLoading(false);
      update(['SettlementPage']);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void getSettlementStats() {
    isListLoading(true);
    _transactionService.getSettlementStats().then((value) {
      print(value['data']['stats']);
      lastSettlement = value['data']['stats']['latestSettlement'].toString();
      nextSettlement = value['data']['stats']['nextSettlement'].toString();
      lastSettlementDate = value['data']['stats']['latestSettlementDate'];
      nextSettlementDate = value['data']['stats']['nextSettlementDate'];
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      //handleError(error);
    });
  }

  void getAllTransaction() {
    try {
      isListLoading(true);
      _transactionService.getAllTransactions().then((value) {
        var trans = List<TransactionModel>.from((value['data']).map((x) => TransactionModel.fromMap(x)));
        transList.value = trans;
        newList.value = trans;
        print(transList.length);
        isListLoading(false);
        update(['Transactions']);
     }).catchError((error) {
  isListLoading(false);

  final msg = handleErrorMessage(error).toLowerCase();

  // ✅ expected sandbox empty state
  if (msg.contains('unable to fetch sandbox payments') ||
      msg.contains('no transaction') ||
      msg.contains('not found') ||
      msg.contains('no record')) {
    transList.clear();
    newList.clear();
    errorMessage.value = '';
    update(['Transactions']);
    return;
  }

  // ❌ real errors only
  handleError(error);
});

    } catch (error) {
      handleError(error);
    }
  }

  void getTransactionSettlements({
    required Function onSuccess,
  }) {
    // ProgressBar().show(context);
    print('hhhh');
    _transactionService.getTransactionsReport().then((value) {
      print('fixed error is $value');
      grossRevenue = value['data']['revenueStats']['grossRevenue'].toString();
      totalRevenue = value['data']['revenueStats']['grossRevenue'].toString();
      netRevenue = value['data']['revenueStats']['netRevenue'].toString();
      // lastSettlement =
      //     value['data']['settlementStats']['latestSettlement'].toString();
      // nextSettlement =
      //     value['data']['settlementStats']['nextSettlement'].toString();
      onSuccess();
      // ProgressBar().hide();
      //getCommision(onSuccess: onSuccess);

      //_model = TransactionSettlement.fromJson(value);

      isLoading(false);
    }).catchError((error) {
      isLoading(false);
      //handleError(error);
      // showSnackBar(content: e);
    });
  }

  void getTransactionByDate({required Function onSuccess, required String startDate, required String endDate}) {
    isLoading(true);
    _startDate = startDate;
    _endDate = endDate;

    _transactionService.getTransactionByDate(startDate, endDate).then((value) {
      print(value);
      totalRevenue = value['data']['totalRevenueForSelectedDateRange'].toString();
      print(totalRevenue);
      onSuccess();
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      String erromsg = handleErrorMessage(e);
      showSnackBar(content: erromsg);
    });
  }

  void getCommision({
    required Function onSuccess,
  }) {
    isLoading(true);

    _transactionService.getCommision().then((value) {
      print(value);
      //commision = value[''];

      onSuccess();
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      print(e);
      // showSnackBar(content: e);
    });
  }

  void getAllWithdrawal() {
    isListLoading(true);
    _transactionService.getWithdrawalHistory().then((value) {
      print(value['data']['content']);
      var trans = List<WithdrawalModel>.from((value['data']['content']).map((x) => WithdrawalModel.fromMap(x)));
      withdrawalList.value = trans;
      print(withdrawalList.length);
      print('hello');
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }
}
