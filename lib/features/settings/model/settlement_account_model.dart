import 'dart:convert';

class SettlementAccountModel {
  int? id;
  String? accountName;
  String? accountNumber;
  String? settlementBankAccountNumber;
  String? bankName;
  String? bankCode;
  String? merchantId;
  bool? primary = false;
  bool? deleted = false;
  
  SettlementAccountModel({
    this.id,
    this.accountName,
    this.accountNumber,
    this.settlementBankAccountNumber,
    this.bankName,
    this.bankCode,
    this.primary,
    this.merchantId,
    this.deleted,
});

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if(id !=null) {
      result.addAll({'id':id});
    }
    if(accountName != null) {
      result.addAll({'settlementBankAccountName': accountName});
    }
    if(accountNumber != null){
      result.addAll({'settlementBankAccountNumber': accountNumber});
    }
    if(bankName != null){
      result.addAll({'settlementBankName': bankName});
    }
    if(bankCode != null) {
      result.addAll({'settlementBankCode': bankCode});
    }
    if(primary != null){
      result.addAll({'isPrimary': primary});
    }
    if(merchantId != null){
      result.addAll({'merchantId': merchantId});
    }
     if(settlementBankAccountNumber != null){
      result.addAll({'settlementBankAccountNumber': settlementBankAccountNumber});
    }
    if(deleted != null){
      result.addAll({'deleted': deleted});
    }

    return result;
  }

  factory SettlementAccountModel.fromMap(Map<String, dynamic> map) {
    return SettlementAccountModel(
      id: map['id'],
      accountName: map['settlementBankAccountName'],
      accountNumber: map['settlementBankAccountNumber'],
      bankName: map['settlementBankName'],
      bankCode: map['settlementBankCode'],
      settlementBankAccountNumber: map['settlementBankAccountNumber'],
      merchantId: map['merchantId'],
      primary: map['isPrimary'],
      deleted: map['deleted'],
    );
  }
  String toJson() => json.encode(toMap());

  factory SettlementAccountModel.fromJson(String source) => SettlementAccountModel.fromMap(json.decode(source));


  @override
  String toString() => 'SettlementAccountModel( id: $id, settlementAccountName: $accountName, settlementBankCode: $bankCode, settlementBankName: $bankName)';


}