import 'dart:convert';

class SettlementModel {
   String? settlementStatus;
    int? settlementNetAmount;
    int? settlementGrossAmount;
    String? merchantId;
    String? settlementReferenceId;
    String? accountSettlementOption;
    String? settlementBeneficiaryAccount;
    String? dateCreated;
    String? settledDate;
    int? wayapayFees;

  SettlementModel({
    this.settlementStatus,
    this.settlementNetAmount,
    this.settlementGrossAmount,
    this.merchantId,
    this.settlementReferenceId,
    this.accountSettlementOption,
    this.settlementBeneficiaryAccount,
    this.settledDate,
    this.dateCreated,
    this.wayapayFees,
  });


  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
  
    if(settlementStatus != null){
      result.addAll({'settlementStatus': settlementStatus});
    }
    if(settlementNetAmount != null){
      result.addAll({'settlementNetAmount': settlementNetAmount});
    }
    if(settlementGrossAmount != null){
      result.addAll({'settlementGrossAmount': settlementGrossAmount});
    }
    if(merchantId != null){
      result.addAll({'merchantId': merchantId});
    }
    if(settledDate !=null) {
      result.addAll({'merchantConfiguredSettlementDate': settledDate});
    }
    if(settlementReferenceId != null){
      result.addAll({'settlementReferenceId': settlementReferenceId});
    }
    if(accountSettlementOption != null){
      result.addAll({'accountSettlementOption': accountSettlementOption});
    }
    if(settlementBeneficiaryAccount != null){
      result.addAll({'settlementBeneficiaryAccount': settlementBeneficiaryAccount});
    }
    if(dateCreated != null){
      result.addAll({'dateCreated': dateCreated});
    }
    if(wayapayFees !=null) {
      result.addAll({'totalFee': wayapayFees});
    }
  
    return result;
  }

  factory SettlementModel.fromMap(Map<String, dynamic> map) {
    return SettlementModel(
      settlementStatus: map['settlementStatus'],
      settlementNetAmount: map['settlementNetAmount']?.toInt(),
      settlementGrossAmount: map['settlementGrossAmount']?.toInt(),
      wayapayFees: map['totalFee']?.toInt(),
      merchantId: map['merchantId'],
      settlementReferenceId: map['settlementReferenceId'],
      accountSettlementOption: map['accountSettlementOption'],
      settledDate: map['merchantConfiguredSettlementDate'],
      settlementBeneficiaryAccount: map['settlementBeneficiaryAccount'],
      dateCreated: map['dateCreated'],
    );
  }

  String toJson() => json.encode(toMap());

  factory SettlementModel.fromJson(String source) => SettlementModel.fromMap(json.decode(source));
}


