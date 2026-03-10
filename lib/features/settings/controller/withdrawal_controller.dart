import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/snackbar.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/settings/model/bank_list_model.dart';
import 'package:wayaquick/features/settings/model/payment_preference_config_model.dart';
import 'package:wayaquick/features/settings/services/settings_services.dart';
import 'package:wayaquick/features/settings/views/account_success.dart';

import '../../../core/network/app_exception.dart';

class WithdrawalController extends GetxController with BaseController {
  final SettingsService _settingsService = SettingsService();
  final introdata = GetStorage();
  var isLoading = false.obs;
  var isLoading2 = false.obs;
  var errorMessage = ''.obs;

  var errorMessageGetSavedBanks = ''.obs;
  String? nameOnBankAccount;
  List<GetBanksListModel> listOfBanks = [];
  List<String> listOfBanksString = [];
  Rx<PaymentPreferenceConfiguration?> paymentRemoteConfig = Rx<PaymentPreferenceConfiguration?>(null);

  void getConfiguredPaymentSettings({Function()? onSuccess}) {
    isLoading2(true);
    _settingsService.getSettingsConfiguration().then((value) {
      if (value['code'] == '00') {
        paymentRemoteConfig.value = PaymentPreferenceConfiguration.fromJson(value['data']);
        onSuccess?.call();
        isLoading2(false);
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading2(false);
    }).catchError((e) {
      isLoading2(false);
      handleError(e);
    });
  }

  void changeSettlementAcc(
      {required String bankDetailId, required String settlementTime, required String settlementType}) {
    isLoading2(true);
    _settingsService
        .changeSettlementAccService(
            bankDetailId: bankDetailId, settlementTime: settlementTime, settlementType: settlementType)
        .then((value) {
      if (value['status']) {
        WayaSnackBar.successSnackBar(message: value['message']);
        isLoading2(false);
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading2(false);
    }).catchError((e) {
      isLoading2(false);
      handleError(e);
    });
  }

  void configurePaymentSetting({
    required bool allowCustomersToCancelSubscriptions,
    required bool emailCustomerForEveryTransaction,
    required bool emailMeForEveryTransaction,
    required bool enableBankPayments,
    required bool enableCardPayments,
    required bool enablePayAttitudePayments,
    required bool enableUSSDPayments,
    required bool enableWalletPayments,
    required bool sendNotificationToAllTeamMembers,
    required bool sendNotificationToBusinessEmailAddressOnly,
    required bool sendNotificationToSpecificUsersOnly,
    required bool settleToBankAccount,
    required bool settleToWalletAccount,
    String? transactionSettlementOption,

  }) {
    isLoading2(true);
    _settingsService
        .configureSettings(
            allowCustomersToCancelSubscriptions: allowCustomersToCancelSubscriptions,
            emailCustomerForEveryTransaction: emailCustomerForEveryTransaction,
            emailMeForEveryTransaction: emailMeForEveryTransaction,
            enableBankPayments: enableBankPayments,
            enableCardPayments: enableCardPayments,
            enablePayAttitudePayments: enablePayAttitudePayments,
            enableUSSDPayments: enableUSSDPayments,
            enableWalletPayments: enableWalletPayments,
            sendNotificationToAllTeamMembers: sendNotificationToAllTeamMembers,
            sendNotificationToBusinessEmailAddressOnly: sendNotificationToBusinessEmailAddressOnly,
            sendNotificationToSpecificUsersOnly: sendNotificationToSpecificUsersOnly,
            settleToBankAccount: settleToBankAccount,
            settleToWalletAccount: settleToWalletAccount)
        .then((value) {
      if (value['code'] == '00') {
        WayaSnackBar.successSnackBar(message: value['message']);

        isLoading2(false);
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading2(false);
    }).catchError((e) {
      isLoading2(false);
      handleError(e);
    });
  }

  void createNewAccount(String accountName, String accountNumber, String bankCode, String bankName) {
    isLoading2(true);
    _settingsService.createSettlementAccount(accountName, accountNumber, bankCode, bankName).then((value) {
      if (value['status']) {
        isLoading2(false);
        Get.to(() => const AccountSuccessful());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading2(false);
    }).catchError((e) {
      isLoading2(false);
      handleError(e);
    });
  }

  void makeWithdrawal(String accountName, String accountNumber, String bankCode, String bankName, String merchantId,
      String amount, String transactionPin) {
    isLoading2(true);
    _settingsService
        .withdraw(accountName, accountNumber, bankCode, bankName, merchantId, amount, transactionPin)
        .then((value) {
      if (value['status']) {
        isLoading(false);
        Get.to(() => const AccountSuccessful());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading2(false);
    }).catchError((e) {
      isLoading2(false);

      handleError(e);
    });
  }

  // getBanksList() {
  //   isLoading(true);
  //   errorMessage.value = '';
  //   String? userId = introdata.read('userId');
  //   _settingsService.getBanksList().then((value) {
  //     if (value['success']) {
  //       isLoading(false);

  //       final banklist = List<GetBanksListModel>.from((value['data']).map((x) => GetBanksListModel.fromJson(x)));
  //       listOfBanks = banklist;
  //       for (var bank in banklist) {
  //         listOfBanksString.add(bank.name!);
  //       }
  //     } else {
  //       isLoading(false);
  //       throw FetchDataException(value['message'], '');
  //     }
  //   }).catchError((e) {
  //     handleError(e);
  //     errorMessage.value = handleErrorMessage(e);
  //     isLoading(false);
  //   });
  // }


 getBanksList() {
  isLoading(true);
  errorMessage.value = '';
  _settingsService.getBanksList().then((value) {
    print('🟢 Response received in WithdrawalController: $value');

    if (value['success'] == true && value['data'] != null) {
      final banklist = List<GetBanksListModel>.from(
          (value['data'] as List).map((x) => GetBanksListModel.fromJson(x)));
      listOfBanks = banklist;
      listOfBanksString = banklist.map((e) => e.name!).toList();
    } else {
      print('⚠️ No banks available: ${value['message']}');
      listOfBanks = [];
      listOfBanksString = [];
      errorMessage.value = value['message'] ?? 'No banks available';
    }

    isLoading(false);
  }).catchError((e) {
    print('🔴 ERROR caught in WithdrawalController.getBanksList(): $e');
    errorMessage.value = handleErrorMessage(e);
    isLoading(false);
  });
}


  verifyAccountNumber(String accountNo, String bankCode, Function onSuccess) {
  isLoading(true);
  errorMessage.value = '';
  nameOnBankAccount = '';

  _settingsService
      .verifyAccountNumber(accountNo: accountNo, bankCode: bankCode)
      .then((value) {
    print('🟢 Name enquiry response: $value');

    // ✅ Use "status" not "success"
    if (value['status'] == true && value['data'] != null) {
      final data = value['data'];

      if (data['accountName'] != null) {
        nameOnBankAccount = data['accountName'];
        onSuccess();
      } else {
        handleError(data['responseMessage'] ?? 'Account Name not found');
      }
    } else {
      handleError(value['message'] ?? 'Name enquiry failed');
    }

    isLoading(false);
  }).catchError((e) {
    handleError(e);
    errorMessage.value = handleErrorMessage(e);
    isLoading(false);
  });
}

}
