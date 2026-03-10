import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/network/app_exception.dart';

import '../../../core/network/base_client.dart';

class SettingsService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  // Future<dynamic> getAllAccount() async {
  //   var merchantId = LocalStorage.getMerchantId();
  //   return await baseClient.get(
  //     url,
  //     '/wayapay-settlement-service/api/v1/transactions/settlements/fetchAllSettlementBankAccount/byMerchant?merchantId=$merchantId',
  //   );
  // }

 Future<dynamic> getAllAccount() async {
  try {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/fetchAllSettlementBankAccount/byMerchant?merchantId=$merchantId',
    );
  } catch (error) {
    // Treat 404 as "no accounts" instead of showing a dialog
    
    // Only rethrow real network errors
    //return Future.error(error);
    print('No settlement accounts found or other error: $error');
  }
}



  Future<dynamic> getSettingsConfiguration() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
        url, '/wayapay-identity-manager/api/v1/waya-merchant/configuration/fetch?merchantId=$merchantId');
  }

  Future<dynamic> changeSettlementAccService(
      {required String bankDetailId, required String settlementTime, required String settlementType}) async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.put(
        url,
        '/wayapay-settlement-service/api/v1/transactions/settlements/changeSettlementAccount?branchCategory=undefined&merchantId=$merchantId&settlementTime=$settlementTime&bankDetailId=$bankDetailId&settlementType=$settlementType',
        {});
  }

  Future<dynamic> configureSettings({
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
  }) async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.patch(url, '/wayapay-identity-manager/api/v1/waya-merchant/configuration', {
      "allowCustomersToCancelSubscriptions": allowCustomersToCancelSubscriptions,
      "defaultCurrency": "NGN",
      "emailCustomerForEveryTransaction": emailCustomerForEveryTransaction,
      "emailMeForEveryTransaction": emailMeForEveryTransaction,
      "enableBankPayments": enableBankPayments,
      "enableCardPayments": enableCardPayments,
      "enablePayAttitudePayments": enablePayAttitudePayments,
      "enableUSSDPayments": enableUSSDPayments,
      "enableWalletPayments": enableWalletPayments,
      "merchantId": merchantId,
      "sendNotificationToAllTeamMembers": sendNotificationToAllTeamMembers,
      "sendNotificationToBusinessEmailAddressOnly": sendNotificationToBusinessEmailAddressOnly,
      "sendNotificationToSpecificUsersOnly": sendNotificationToSpecificUsersOnly,
      "settleToBankAccount": settleToBankAccount,
      "settleToWalletAccount": settleToWalletAccount
    });
  }

  Future<dynamic> createSettlementAccount(
      String accountName, String accountNumber, String bankCode, String bankName) async {
    var merchantId = LocalStorage.getMerchantId();
    try {
      var map = <String, dynamic>{};
      map['bankAccountName'] = accountName;
      map['bankAccountNumber'] = accountNumber;
      map['bankCode'] = bankCode;
      map['bankName'] = bankName;
      return await baseClient.post(
          url,
          '/wayapay-settlement-service/api/v1/transactions/settlements/addBankAccount?merchantId=$merchantId&settlementTime=DAILY&branchCategory',
          map);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> withdraw(String accountName, String accountNumber, String bankCode, String bankName,
      String merchantId, String amount, String transactionPin) async {
    try {
      var map = <String, dynamic>{};
      map['accountName'] = accountName;
      map['accountNo'] = accountNumber;
      map['bankCode'] = bankCode;
      map['bankName'] = bankName;
      map['merchantId'] = merchantId;
      map['amount'] = amount;
      map['transactionPin'] = transactionPin;
      return await baseClient.post(url, '/payment-gateway/api/v1/wallet/withdrawal', map);
    } catch (error) {
      return Future.error(error);
    }
  }

  // Future<dynamic> getBanksList() async {
  //   try {
  //     return await baseClient.get(
  //       url,
  //       '/wayapay-settlement-service/api/v1/transactions/settlements/commercial-banks',
  //     );
  //   } catch (error) {
  //     return Future.error(error);
  //   }
  // }

Future<dynamic> getBanksList() async {
  print('🔵 SettingsService.getBanksList() called');

  try {
    final res = await baseClient.get(
      url,
      '/merchant-middleware/api/v1/up/virtual-account/banks',
    );

    print('🟢 Raw response: $res');

    if (res['status'] == true) {
      return {
        'success': true,
        'data': res['data'],
        'message': res['message'],
      };
    } else {
      return {
        'success': false,
        'data': [],
        'message': res['message'] ?? 'No banks available',
      };
    }
  } catch (error) {
    print('🔴 ERROR caught in SettingsService.getBanksList(): $error');
    return {
      'success': false,
      'data': [],
      'message': error.toString(),
    };
  }
}



  Future<dynamic> verifyAccountNumber({required String accountNo, required String bankCode}) async {
    try {
      return await baseClient.post(url, '/merchant-middleware/api/v1/up/virtual-account/payouts/name-enquiry',
      
          {"accountNumber": accountNo, "bankCode": bankCode,"enquiryType": "OTHERS" });
    } catch (error) {
      return Future.error(error);
    }
  }
}
