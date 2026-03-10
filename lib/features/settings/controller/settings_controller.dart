import 'package:get/get.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/settings/model/settlement_account_model.dart';
import 'package:wayaquick/features/settings/services/settings_services.dart';

class SettingsController extends GetxController with BaseController {
  final SettingsService _settingsService = SettingsService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var accountNumber = ''.obs;
  var settleAcctList = <SettlementAccountModel>[].obs;
  var newSettleList = <SettlementAccountModel>[].obs;
  var emptyMessage = 'No settlement account record'.obs;
  var savedBanks = <SettlementAccountModel>[].obs;

  List<SettlementAccountModel> accountList = [];

  SettlementAccountModel? primaryAcct;

  // void getAllSettlementAccount({Function()? onSuccess}) {
  //   isLoading(true);
  //   _settingsService.getAllAccount().then((value) {
  //     print('Here...');
  //     print(value['data']);
  //     print(value['message']);
  //     try {
  //       accountNumber.value = value['data'][0]['settlementBankAccountNumber'];
  //       onSuccess?.call();
  //       if (value['message'] == "Success") {
  //         var trans = List<SettlementAccountModel>.from((value['data']).map((x) => SettlementAccountModel.fromMap(x)));
  //         settleAcctList.value = trans;
  //         accountList = trans;
  //         primaryAcct = trans.firstWhere((element) => element.primary == true);
  //         print('What is happening');
  //         print(primaryAcct);
  //         print(settleAcctList.length);
  //         print(newSettleList.length);
  //         print(accountList.length);
  //         print('Fetching all settlement accounts');
  //         update(['PrimaryAccount']);

  //         isLoading(false);
  //       }
  //     } catch (error) {
  //       print(error);
  //     }
  //   }).catchError((error) {
  //     isListLoading(false);
  //     handleError(error);
  //   });
  // }

void getAllSettlementAccount({Function()? onSuccess}) {
  isLoading(true);

  _settingsService.getAllAccount().then((value) {
    print('Here...');
    print(value);

    // Check if data exists and is not empty
    if (value != null && value['data'] != null && (value['data'] as List).isNotEmpty) {
      try {
        // Map to SettlementAccountModel
        var trans = List<SettlementAccountModel>.from(
            (value['data'] as List).map((x) => SettlementAccountModel.fromMap(x))
        );


        settleAcctList.value = trans;
        accountList = trans;

        // Find primary account safely
        primaryAcct = trans.firstWhere((element) => element.primary == true, orElse: () => trans.first);

        // Set accountNumber to first account
        accountNumber.value = trans.first.settlementBankAccountNumber!;

        update(['PrimaryAccount']);
        onSuccess?.call();

        print('Primary account: $primaryAcct');
      } catch (e) {
        print("Error parsing settlement accounts: $e");
        // You can log the error but do NOT show a dialog
      }
    } else {
      // Handle empty list gracefully
      settleAcctList.value = [];
      accountList = [];
      primaryAcct = null;
      accountNumber.value = '';
      print("No settlement accounts found for this merchant");
      // ✅ Do NOT show a dialog here
    }

    isLoading(false);
  }).catchError((error) {
    isLoading(false);
    print("API Error: $error");
    // Only show dialog for real network errors
    if (!error.toString().contains("404")) {
      handleError(error); // Will show error dialog
    } else {
      // 404 is "no accounts", silently ignore
      print("No settlement accounts found (404)");
    }
});

}

}
