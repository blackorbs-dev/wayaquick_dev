import 'dart:convert';

class SavedBanksModel {
  final String accountName;
  final String accountNumber;
  final String bankName;
  final String bankCode;
  final String rubiesBankCode;
  final String userId;
  SavedBanksModel({
    required this.accountName,
    required this.accountNumber,
    required this.bankName,
    required this.bankCode,
    required this.rubiesBankCode,
    required this.userId,
  });

  SavedBanksModel copyWith({
    String? accountName,
    String? accountNumber,
    String? bankName,
    String? bankCode,
    String? rubiesBankCode,
    String? userId,
  }) {
    return SavedBanksModel(
      accountName: accountName ?? this.accountName,
      accountNumber: accountNumber ?? this.accountNumber,
      bankName: bankName ?? this.bankName,
      bankCode: bankCode ?? this.bankCode,
      rubiesBankCode: rubiesBankCode ?? this.rubiesBankCode,
      userId: userId ?? this.userId,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'accountName': accountName,
      'accountNumber': accountNumber,
      'bankName': bankName,
      'bankCode': bankCode,
      'rubiesBankCode': rubiesBankCode,
      'userId': userId,
    };
  }

  factory SavedBanksModel.fromMap(Map<String, dynamic> map) {
    return SavedBanksModel(
      accountName: map['accountName'] ?? '',
      accountNumber: map['accountNumber'] ?? '',
      bankName: map['bankName'] ?? '',
      bankCode: map['bankCode'] ?? '',
      rubiesBankCode: map['rubiesBankCode'] ?? '',
      userId: map['userId'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());

  factory SavedBanksModel.fromJson(String source) =>
      SavedBanksModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'SavedBanks(accountName: $accountName, accountNumber: $accountNumber, bankName: $bankName, bankCode: $bankCode, rubiesBankCode: $rubiesBankCode, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SavedBanksModel &&
        other.accountName == accountName &&
        other.accountNumber == accountNumber &&
        other.bankName == bankName &&
        other.bankCode == bankCode &&
        other.rubiesBankCode == rubiesBankCode &&
        other.userId == userId;
  }

  @override
  int get hashCode {
    return accountName.hashCode ^
    accountNumber.hashCode ^
    bankName.hashCode ^
    bankCode.hashCode ^
    rubiesBankCode.hashCode ^
    userId.hashCode;
  }
}
