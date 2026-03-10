import 'dart:io';

import 'package:get_storage/get_storage.dart';
import '../../../core/network/base_client.dart';
import '../../../core/helpers/get_storage.dart';

class VirtualAccountService {

  final introdata = GetStorage();
  BaseClient baseClient = BaseClient();

  String getToken(){
    return introdata.read("token");
  }

 
 Future<dynamic> createStaticVA() async {
  var merchantId = LocalStorage.getMerchantId();
  var userId = introdata.read("userId");

  print("CREATE STATIC VA");
  print("merchantId=$merchantId");
  print("userId=$userId");

  try {
    final response = await baseClient.post(
      url,
      '/merchant-middleware/api/v1/up/virtual-account/create-static-accounts',

      {
        "merchantId": merchantId,
        "userId": userId,
      },
    );

    
    print("✅ API RESPONSE:");
    print(response);

    
    return response;

  } catch (e, stack) {
    print("❌ NETWORK/API ERROR:");
    print("Exception Type: ${e.runtimeType}");
    print("Exception: $e");
    print("StackTrace: $stack");

   
    if (e is SocketException) {
      return {
        "code": "NETWORK_ERROR",
        "message": "Cannot reach server",
        "error": e.toString()
      };
    }

  
    return {
      "code": "ERROR",
      "message": e.toString(),
    };
  }
}


Future<dynamic> fetchWallet() async {
  try {
    final token = getToken(); 
    if (token == null || token.isEmpty) {
      return {
        "status": false,
        "message": "Missing token for authorization"
      };
    }

    return await baseClient.get(
      url,
      '/merchant-middleware/api/v1/up/virtual-account/wallet',
  
    );
  } catch (e, stack) {
    print("❌ FETCH WALLET ERROR:");
    print("Exception: $e");
    print("StackTrace: $stack");

    return {
      "status": false,
      "message": "Failed to fetch wallet",
      "error": e.toString(),
    };
  }
}


  Future<dynamic> topup({
    required double amount,
    required String method,
  }) async {

    var merchantId = LocalStorage.getMerchantId();

    try {
      return await baseClient.post(
        url,
        '/wayapay-payment-manager/api/v1/virtual-accounts/static/topup',
        {
          "merchantId": merchantId,
          "amount": amount,
          "method": method
        }
      );
    } catch(e){
      return Future.error(e);
    }
  }


  Future<dynamic> createDynamicVA({
    required double amount,
    required double min,
    required double max,
  }) async {

    var merchantId = LocalStorage.getMerchantId();

    try {
      return await baseClient.post(
        url,
        '/wayapay-payment-manager/api/v1/up/virtual-accounts/dynamic',
        {
          "merchantId": merchantId,
          "amount": amount,
          "minAmount": min,
          "maxAmount": max
        }
      );
    } catch(e){
      return Future.error(e);
    }
  }


Future<dynamic> fetchTransactions({
  required String accountNumber,
  String? startDate,
  String? endDate,
  String? status,
  String? transactionType,
  int page = 0,
  int size = 100,
}) async {

  try {

    String query =
        "/merchant-middleware/api/v1/up/virtual-account/transaction-history"
        "?accountNumber=$accountNumber"
        "&page=$page"
        "&size=$size";

    if (startDate != null) {
      query += "&startDate=$startDate";
    }
    if (endDate != null) {
      query += "&endDate=$endDate";
    }
    if (status != null) {
      query += "&status=$status";
    }
    if (transactionType != null) {
      query += "&transactionType=$transactionType";
    }

    return await baseClient.get(
      url,
      query,
    );

  } catch (e) {
    return Future.error(e);
  }
}

}
