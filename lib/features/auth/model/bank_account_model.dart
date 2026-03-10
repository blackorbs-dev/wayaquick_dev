class BankAccountModel {
  int? id;
  String? bankName;
  String? bankCode;
  String? accountNumber;
  String? accountName;
  String? userId;
  bool? deleted;

  BankAccountModel(
      {this.id,
      this.bankName,
      this.bankCode,
      this.accountNumber,
      this.accountName,
      this.userId,
      this.deleted});

  BankAccountModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bankName = json['bankName'];
    bankCode = json['bankCode'];
    accountNumber = json['accountNumber'];
    accountName = json['accountName'];
    userId = json['userId'];
    deleted = json['deleted'];
  }

 

  @override
  String toString() {
    return 'BankAccountModel(id: $id, bankName: $bankName, bankCode: $bankCode, accountNumber: $accountNumber, accountName: $accountName, userId: $userId, deleted: $deleted)';
  }
}
