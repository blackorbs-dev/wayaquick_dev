import 'dart:io';

import 'package:get/get.dart';
import 'package:wayaquick/features/virtual_account/service/virtual_account_service.dart';
import '../../../core/network/base_controller.dart';
import '../../../core/network/app_exception.dart';

class VirtualAccountController extends GetxController with BaseController {

  final VirtualAccountService _service = VirtualAccountService();

 
  var isLoading=false.obs;
  var isListLoading=false.obs;

  var hasAccount=false.obs;
  var accountNumber="".obs;
  var bankName="WayaBank".obs;
  var balance=0.0.obs;

  var searchQuery = "".obs;
var selectedStatus = "".obs;
var selectedType = "".obs;

void applyFilters() {
  loadTransactions(
    status: selectedStatus.value.isEmpty ? null : selectedStatus.value,
    transactionType:
        selectedType.value.isEmpty ? null : selectedType.value,
  );
}


 
  var transactions=[].obs;

 
  var dynamicAccount="".obs;
  var expirySeconds=0.obs;
  var expectedAmount=0.0.obs;

@override
void onInit() {
  super.onInit();
  checkIfWalletExists();
}


void checkIfWalletExists() async {
  isLoading(true);

  try {
    final wallet = await _service.fetchWallet();

    print("🔍 CHECK WALLET RESPONSE:");
    print(wallet);

    if (wallet['status'] == true && wallet['data'] != null) {
      final walletData = wallet['data'];

      accountNumber.value = walletData['accountNumber'] ?? "";
      bankName.value = walletData['bankName'] ?? "WayaBank";
      balance.value =
          (walletData['walletBalance'] ?? 0).toDouble();

      hasAccount.value = true;

      loadTransactions();
    } else {
      hasAccount.value = false;
    }
  } catch (e) {
    print("❌ CHECK WALLET ERROR: $e");
    hasAccount.value = false;
  } finally {
    isLoading(false);
  }
}


void requestStaticAccount({required Function() onSuccess}) {
  isLoading(true);

  _service.createStaticVA().then((value) async {
    print("⚡ BACKEND RESPONSE IN CONTROLLER:");
    print(value);

   
    if (value['status'] != true) {
      Get.snackbar("API Error", value['message'] ?? "Unknown error from server");
      isLoading(false);
      return;
    }

    try {
  
      final wallet = await _service.fetchWallet();
      final walletData = wallet['data'];

      accountNumber.value = walletData?['accountNumber'] ?? "";
      bankName.value = walletData?['bankName'] ?? "WayaBank";
      balance.value = (walletData?['walletBalance'] ?? 0).toDouble();
      hasAccount.value = true;

      
      loadTransactions();

      onSuccess();

    } catch (e) {
      print("❌ FETCH WALLET/TRANSACTION ERROR:");
      print(e);
      Get.snackbar("Error", "Failed to fetch wallet details");
    } finally {
      isLoading(false);
    }

  }).catchError((e, stack) {
    isLoading(false);
    print("❌ STATIC ACCOUNT ERROR:");
    print(e);
    Get.snackbar("Network Error", e.toString());
  });
}



void loadTransactions({
  String? status,
  String? transactionType,
}) {

  isListLoading(true);

  _service.fetchTransactions(
    accountNumber: accountNumber.value,
    status: status,
    transactionType: transactionType,
  ).then((value){

    isListLoading(false);

    if(value['status'] == true){
      transactions.value = value['data'] ?? [];
    } else {
      Get.snackbar("API Error", value['message'] ?? "Failed to load transactions");
    }

  }).catchError((e){
    isListLoading(false);
    print("❌ TRANSACTION FETCH ERROR: $e");
    Get.snackbar("Error", "Failed to fetch transaction history");
  });
}

  void topupWallet({
    required double amount,
    required String method,
    required Function() onSuccess,
  }){

    isLoading(true);

    _service.topup(amount:amount,method:method).then((value){

      isLoading(false);

      if(value['code']=="00"){

        balance.value += amount;

        transactions.insert(0,{
          "type":"TOPUP-$method",
          "amount":amount
        });

        onSuccess();

      }else{
        throw FetchDataException(value['message'], '');
      }

    }).catchError((e){

      isLoading(false);
      handleError(e);

    });
  }

 

  void createDynamicAccount({
    required double amount,
    required double min,
    required double max,
    required Function() onSuccess,
  }){

    isLoading(true);

    _service.createDynamicVA(
      amount:amount,
      min:min,
      max:max
    ).then((value){

      isLoading(false);

      if(value['code']=="00"){

        dynamicAccount.value =
            value['data']?['accountNumber'] ?? "";

        expirySeconds.value =
            value['data']?['expirySeconds'] ?? 1800;

        expectedAmount.value=amount;

        _startExpiryTimer();

        onSuccess();

      }else{
        throw FetchDataException(value['message'], '');
      }

    }).catchError((e){

      isLoading(false);
      handleError(e);

    });
  }



  void _startExpiryTimer(){

    Future.doWhile(() async{

      await Future.delayed(const Duration(seconds:1));

      if(expirySeconds.value<=0){
        dynamicAccount.value="";
        return false;
      }

      expirySeconds.value--;
      return true;

    });
  }

}
