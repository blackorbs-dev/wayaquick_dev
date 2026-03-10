// ignore_for_file: avoid_print

import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/network/base_client.dart';

class TransactionService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Future<dynamic> getAllTransactions() async {
    var merchantId = LocalStorage.getMerchantId();
    print('I got here');
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/report/query/$merchantId?size=1000&order=DESC',
    );
  }

  Future<dynamic> getTransactionsReport() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/transactions/report/overview/?merchantId=$merchantId',
    );
  }

  Future<dynamic> getCommision() async {
    var userId = LocalStorage.getUserId();
    return await baseClient.get(
      url,
      '/temporal-service/api/v1/wallet/commission-accounts/$userId',
    );
  }

  Future<dynamic> getTransactionByDate(String startDate, String endDate) async {
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/transactions/report/year-month-stats?endDate=$endDate&startDate=$startDate',
    );
  }

  Future<dynamic> getTotalWithdrawal() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/audit/balance/$merchantId',
    );
  }

  Future<dynamic> getWalletBalance() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/audit/balance/$merchantId',
    );
  }

  Future<dynamic> getSettlementStats() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/report/stats?merchantId=$merchantId',
    );
  }

  Future<dynamic> getWithdrawalHistory() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/withdrawal/histories?merchantId=$merchantId&pageNo=1&pageSize=20',
    );
  }
}
