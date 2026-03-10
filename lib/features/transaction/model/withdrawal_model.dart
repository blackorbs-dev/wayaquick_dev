import 'dart:convert';

class WithdrawalModel {
  String? createdDate;
  String? accountOption;
  String? status;
  String? refNo;
  String? amount;
  String? paymentType;

  WithdrawalModel({
    this.createdDate,
    this.accountOption,
    this.status,
    this.refNo,
    this.amount,
    this.paymentType,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (createdDate != null) {
      result.addAll({'dateCreated': createdDate});
    }
    if (accountOption != null) {
      result.addAll({'accountSettlementOption': accountOption});
    }
    if (status != null) {
      result.addAll({'settlementStatus': status});
    }
    if (refNo != null) {
      result.addAll({'paymentReferenceNumber': refNo});
    }
    if (amount != null) {
      result.addAll({'totalSettledAmount': amount});
    }
    if(paymentType != null) {
      result.addAll({'paymentType': paymentType});
    }
    return result;
  }

  factory WithdrawalModel.fromMap(Map<String, dynamic> map) {
    return WithdrawalModel(
      createdDate: map['dateCreated'],
      accountOption: map['accountSettlementOption'],
      status: map['settlementStatus'],
      refNo: map['paymentReferenceNumber'],
      paymentType: map['paymentType'],
      amount: map['totalSettledAmount'].toString(),
    );
  }

  String toJson() => json.encode(toMap());

  factory WithdrawalModel.fromJson(String source) =>
      WithdrawalModel.fromMap(json.decode(source));

}
