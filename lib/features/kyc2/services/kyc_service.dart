// ignore_for_file: avoid_print
import 'package:wayaquick/core/network/base_client.dart';

import '../model/director_kyc.dart';

class KYCService {
  BaseClient baseClient = BaseClient();

  Future<dynamic> verifyNewUserBvnService({required String bvn}) async {
    try {
      return await baseClient.post(noToken: true, url, '/kyc-servicev2/no-auth/verify?bvn=$bvn', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> isBVNVerified(String userId) async {
    try {
      return await baseClient.get(
        url,
        '/kyc-service/kyc/isBvnLinked/$userId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> validateConsent(String code) async {
    try {
      return await baseClient.post(url, '/nip-bvn-service/api/v1/bvn-service/validate-with-consent?code=$code', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> kycVerifyBVNOTP(String userId, String otpcode) async {
    try {
      return await baseClient
          .post(url, '/bvn-service/bvn/validateBvn/$userId/$otpcode', {'otp': otpcode, "userId": userId});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> kycResendBVNOTP(
    String userId,
  ) async {
    try {
      return await baseClient.post(url, '/bvn-service/bvn/resendOTP/$userId', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  // Future<dynamic> fetchKycRequirementData(String userId) async {
  //   try {
  //     return await baseClient.post(url, '/kyc-servicev2/api/v1/kyc/requirementData/$userId', {});
  //   } catch (error) {
  //     print(error) ;
  //   }
  // }

  // Future<dynamic> fetchKycStatus(String userId) async {
  //   try {
  //     return await baseClient.post(url, '/kyc-servicev2/api/v1/kyc/requirementData/$userId', {});
  //   } catch (error) {
  //    print(error) ;
  //   }
  // }

  // Future<dynamic> getKycLevel(
  //   String userId,
  // ) async {
  //   try {
  //     return await baseClient.get(url, '/kyc-servicev2/api/v1/kyc/fetchCurrentLevel/$userId');
  //   } catch (error) {
  //     return Future.error(error);
  //   }
  // }

  Future<int> getKycLevel(String userId) async {
  try {
    final response = await baseClient.get(
      url,
      '/kyc-servicev2/api/v1/kyc/fetchCurrentLevel/$userId',
    );

    return response['data']['level'] ?? 0;
  } catch (error) {
    // ✅ 404 = KYC not started
    if (error.toString().contains('404')) {
      return 0;
    }
    rethrow;
  }
}


  // Future<dynamic> getCACKycLevel(String userId, String profileId) async {
  //   try {
  //     return await baseClient.get(url, '/kyc-servicev2/api/v1/kyc/cac/fetchBusinessKycCurrentLevel/$userId/$profileId');
  //   } catch (error) {
  //     return Future.error(error);
  //   }
  // }


  Future<int> getCACKycLevel(String userId, String profileId) async {
  try {
    final response = await baseClient.get(
      url,
      '/kyc-servicev2/api/v1/kyc/cac/fetchBusinessKycCurrentLevel/$userId/$profileId',
    );

    return response['data']['level'] ?? 0;
  } catch (error) {
    if (error.toString().contains('404')) {
      return 0;
    }
    rethrow;
  }
}


  Future<dynamic> fetchCorporateKycStatus(String userId, String profileId) async {
    try {
      return await baseClient.get(
        url,
        '/kyc-servicev2/api/v1/kyc/cac/fetchAllBusinessKycData/$userId/$profileId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getDirectorAndShareholder(String userId, String profileId) async {
    try {
      return await baseClient.get(
        url,
        '/kyc-servicev2/api/v1/kyc/cac/fetchBusiness/$userId/$profileId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> verifyDirectorBvn(String directorId, String bizId) async {
    try {
      return await baseClient.get3(
        url,
        '/kyc-servicev2/api/v1/kyc/cac/redirect/director/$directorId/$bizId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getUploadDirShaDocs(String userId, String profileId) async {
    try {
      return await baseClient.get(
        url,
        '/kyc-servicev2/api/v1/kyc/cac/fetchAllBusinessDocuments/$userId/$profileId',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> createKyc(
      {required String userId, required String profileId, required Map<String, dynamic> data}) async {
    try {
      return await baseClient.post(url, '/kyc-servicev2/api/v1/kyc/cac/createKyc/$userId/$profileId', data);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> directorCACUpload(
      {required String userId,
      required String profileId,
      required int businessId,
      int? directorId,
      required DirectorKyc model,
      required bool isUpdate}) async {
    try {
      if (isUpdate && directorId != null) {
        print('is Update o');
        return await baseClient.put(
            url, '/kyc-servicev2/api/v1/kyc/cac/updateBusinessDirector/$directorId', model.toMap());
      } else {
        print('is Not Update o');
        return await baseClient.post(
            url, '/kyc-servicev2/api/v1/kyc/cac/createBusinessDirector/$businessId/$userId/$profileId', model.toMap());
      }
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> shareHolderCACUpload(
      {required String userId,
      required String profileId,
      required int businessId,
      int? directorId,
      required DirectorKyc model,
      required bool isUpdate}) async {
    try {
      if (isUpdate && directorId != null) {
        return await baseClient.put(
            url, '/kyc-servicev2/api/v1/kyc/cac/updateBusinessShareholder/$directorId', model.toMap());
      } else {
        return await baseClient.post(url,
            '/kyc-servicev2/api/v1/kyc/cac/createBusinessShareHolder/$businessId/$userId/$profileId', model.toMap());
      }
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> upgradeTier2({
    required String userId,
    required String profileId,
  }) async {
    try {
      return await baseClient.put(url, '/kyc-servicev2/api/v1/kyc/cac/upgradeKycLevel2/$userId/$profileId', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> tier4DocumentUpload(String businessId, Map<String, dynamic> data) async {
    try {
      return await baseClient.put(url, '/kyc-servicev2/api/v1/kyc/cac/uploadOtherDocument/$businessId', data);
    } catch (error) {
      return Future.error(error);
    }
  }

  //   Future<dynamic> tier4DocumentUpload(
  //     String userId, Map<String, dynamic> data, String documentName) async {
  //   try {
  //     return await baseClient.put(
  //         url,
  //         '/file-resource-service/upload/others/?fileName=$documentName&userId=$userId',
  //         data);
  //   } catch (error) {
  //     return Future.error(error);
  //   }
  // }

  Future<dynamic> kycBvnLink() async {
    try {
      return await baseClient.get3(
        url,
        '/kyc-servicev2/api/v1/kyc/redirect',
      );
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> sendEmailNotificationToAdmin({
    required String personalisedMessage,
    required String customerEmail,
    required String customerFirstname,
    required String customerLastname,
    String? customerBvn,
  }) async {
    final payload = {
      "attachment": "string",
      "data": {
        "message": personalisedMessage,
        "names": [
          {
            "email": url.contains('staging') ? 'staging.wayaadmin@wayapaychat.com' : 'live.wayaadmin@wayapaychat.com',
            "fullName": "Waya Admin"
          }
        ]
      },
      "eventCategory": "WELCOME",
      "eventType": "EMAIL",
      "htmlCode": customerBvn == null
          ? "<p>Email: $customerEmail</p> <p>Name: $customerFirstname $customerLastname</p>"
          : "<p>Email: $customerEmail</p> <p>Name: $customerFirstname $customerLastname</p> <p>BVN: $customerBvn",
      "initiator": customerFirstname,
      // "phoneNumber": "string",
      "productType": "WAYABANK",
      "subject": personalisedMessage
    };
    try {
      return await baseClient.post(url, '/notification-service/email-notification', payload);
    } catch (error) {
      Future.error(error);
    }
  }

  Future<dynamic> updateTransactionLimit({
    required String userId,
    required String transCount,
    required String transLimit,
  }) async {
    try {
      return await baseClient.post(
          url, '/kyc-service/kyc/admin/update/$userId?transactionCount=$transCount&transactionLimit=$transLimit', {});
    } catch (error) {
      return Future.error(error);
    }
  }
}
