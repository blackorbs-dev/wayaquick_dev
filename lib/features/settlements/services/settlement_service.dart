import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';

import '../../../core/network/base_client.dart';

class SettlementService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Future<dynamic> getAllSettlements() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-settlement-service/api/v1/transactions/settlements/all/byMerchant?field=all&merchantId=$merchantId&value=all',
    );
  }

  Future<dynamic> getTotalWithdrawal() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/wallet/withdrawal/stats/$merchantId',
    );
  }

  Future<dynamic> getWalletBalance() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/wallet/balance/$merchantId',
    );
  }
}
