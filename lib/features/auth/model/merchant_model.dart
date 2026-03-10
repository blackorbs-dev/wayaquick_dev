import 'dart:convert';

class MerchantModel {
  String? merchantId;
  String? userId;

  String? merchantName;

  String? merchantSecretKey;
  String? merchantSecretTestKey;
  String? merchantProductionSecretKey;
  String? merchantPublicTestKey;
    String? settlementBankAccount;
  String? settlementBankName;
  String? settlementBankAccountName;
  String? merchantPhoneNumber;

  //String? merchantName;

  MerchantModel({
    this.merchantId,
    this.userId,
    this.merchantName,
    this.merchantSecretKey,
    this.merchantPublicTestKey,
    this.merchantSecretTestKey,
    this.merchantProductionSecretKey,
     this.settlementBankAccount,
      this.settlementBankName,
     this.settlementBankAccountName,
     this.merchantPhoneNumber
  });




  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (merchantId != null) {
      result.addAll({'merchantId': merchantId});
    }
    if (userId != null) {
      result.addAll({'userId': userId});
    }
    if (settlementBankAccount != null) {
      result.addAll({'settlementBankAccount': settlementBankAccount});
    }
    if (settlementBankName != null) {
      result.addAll({'settlementBankName': settlementBankName});
    }
    if (settlementBankAccountName != null) {
      result.addAll({'settlementBankAccountName': settlementBankAccountName});
    }

    if (merchantSecretKey != null) {
      result.addAll({'merchantSecretKey': merchantSecretKey});
    }

    if (merchantPublicTestKey != null) {
      result.addAll({'merchantPublicTestKey': merchantPublicTestKey});
    }
       if (merchantPublicTestKey != null) {
      result.addAll({'merchantSecretTestKey': merchantSecretTestKey});
    }
       if (merchantPublicTestKey != null) {
      result.addAll({'merchantProductionSecretKey': merchantProductionSecretKey});
    }
    if (merchantPhoneNumber != null) {
  result.addAll({'merchantPhoneNumber': merchantPhoneNumber});
}


    return result;
  }

  factory MerchantModel.fromMap(Map<String, dynamic> map) {
  final settlement = map['settlementBankDetail'];

  return MerchantModel(
    merchantId: map['merchantId']?.toString(),
    userId: map['userId']?.toString(),
    merchantName: map['merchantName']?.toString(),
    merchantPhoneNumber: map['merchantPhoneNumber']?.toString(),
    merchantPublicTestKey: map['merchantPublicTestKey']?.toString(),
    merchantSecretKey: map['merchantSecretKey']?.toString(),
    merchantProductionSecretKey:
        map['merchantProductionSecretKey']?.toString(),
    merchantSecretTestKey: map['merchantSecretTestKey']?.toString(),

    // ✅ SAFE settlement fields
    settlementBankName:
        settlement != null ? settlement['settlementBankName'] : null,
    settlementBankAccount:
        settlement != null ? settlement['settlementBankAccount'] : null,
    settlementBankAccountName:
        settlement != null ? settlement['settlementBankAccountName'] : null,
  );
}


  // factory MerchantModel.fromMap(Map<String, dynamic> map) {
  //   return MerchantModel(
  //     merchantId: map['merchantId'].toString(),
  //     userId: map['userId'].toString(),
  //     merchantName: map['merchantName']?.toString(),
  //      merchantPhoneNumber: map['merchantPhoneNumber']?.toString(),  
  //     merchantPublicTestKey: map['merchantPublicTestKey'].toString(),
  //     merchantSecretKey: map['merchantSecretKey'].toString(),
  //     merchantProductionSecretKey: map['merchantProductionSecretKey'].toString(),
  //     merchantSecretTestKey: map['merchantSecretTestKey'].toString(),
  //   );
  // }

  String toJson() => json.encode(toMap());
  factory MerchantModel.fromJson(String source) => MerchantModel.fromMap(json.decode(source));
}
