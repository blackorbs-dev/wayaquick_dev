import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';

import '../../../core/network/base_client.dart';

class KycServices {
  final introdata = GetStorage();
  BaseClient baseClient = BaseClient();

  String getToken() {
    String token = introdata.read("token");
    return token;
  }

  Map<String, String> get headers => {
        "Content-Type": "application/json",
      };

  Future<dynamic> fetchDirectorDetails({required String merchantId}) async {
    try {
      return await baseClient.get(
          url, '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc/fetchDirectorKyc?merchantId=$merchantId');
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getKycDetails() async {
    var merchantId = LocalStorage.getMerchantId();
    return await baseClient.get(
      url,
      '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc/$merchantId',
    );
  }

  Future<dynamic> getIndustryList() async {
    try {
      return await baseClient.get(
        url,
        '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc/business-industry',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getBusinessKYC() async {
    var merchantId = LocalStorage.getMerchantId();
    try {
      return await baseClient.get(
        url,
        '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc/$merchantId',
      );
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<dynamic> createBusinessKyc(KycRequestDto model) async {
    try {
      return await baseClient.post(url, '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc', model.toJson());
    } catch (e) {
      return Future.error(e);
    }

    // if (response['code'] == "00") {
    //   return Future.value(['content']);
    // } else {
    //   return Future.error(body['message']);
    // }
  }

  Future<dynamic> submitKycService() async {
    var merchantId = LocalStorage.getMerchantId();
    try {
      return await baseClient
          .post(url, '/wayapay-identity-manager/api/v1/waya-merchant/business-kyc/submit?merchantId=$merchantId', {});
    } catch (e) {
      return Future.error(e);
    }
  }
}
