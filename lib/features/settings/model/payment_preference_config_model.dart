class PaymentPreferenceConfiguration {
  PaymentPreferenceConfiguration({
    required this.merchantId,
    required this.merchantConfigurationId,
    required this.refNo,
    required this.createdAt,
    required this.updatedAt,
    required this.emailMeForEveryTransaction,
    required this.emailCustomerForEveryTransaction,
    required this.defaultCurrency,
    required this.enableCardPayments,
    required this.enableUssdPayments,
    required this.enablePayAttitudePayments,
    required this.enableWalletPayments,
    required this.enableBankPayments,
    required this.placeSettlementOnHoldUntil,
    required this.settleToBankAccount,
    required this.settleToWalletAccount,
    required this.allowCustomersToCancelSubscriptions,
    required this.sendNotificationToBusinessEmailAddressOnly,
    required this.sendNotificationToAllTeamMembers,
    required this.sendNotificationToSpecificUsersOnly,
    required this.isDeleted,
    required this.selectedUsersToReceiveEmailNotifications,
    required this.settlementBankAccount,
    required this.merchantSettlementBankAccountId,
    required this.settlementInterval,
    required this.settlementType,
    required this.transactionSettlementOption,
    required this.settlementAmountLimit,
  });

  final String? merchantId;
  final String? merchantConfigurationId;
  final String? refNo;
  final DateTime? createdAt;
  final dynamic updatedAt;
  final bool? emailMeForEveryTransaction;
  final bool? emailCustomerForEveryTransaction;
  final String? defaultCurrency;
  final bool? enableCardPayments;
  final bool? enableUssdPayments;
  final bool? enablePayAttitudePayments;
  final bool? enableWalletPayments;
  final bool? enableBankPayments;
  final dynamic placeSettlementOnHoldUntil;
  final bool? settleToBankAccount;
  final bool? settleToWalletAccount;
  final bool? allowCustomersToCancelSubscriptions;
  final bool? sendNotificationToBusinessEmailAddressOnly;
  final bool? sendNotificationToAllTeamMembers;
  final bool? sendNotificationToSpecificUsersOnly;
  final bool? isDeleted;
  final dynamic selectedUsersToReceiveEmailNotifications;
  final dynamic settlementBankAccount;
  final dynamic merchantSettlementBankAccountId;
  final String? settlementInterval;
  final String? settlementType;
  final String? transactionSettlementOption;
  final num? settlementAmountLimit;

  factory PaymentPreferenceConfiguration.fromJson(Map<String, dynamic> json) {
    return PaymentPreferenceConfiguration(
      merchantId: json["merchantId"],
      merchantConfigurationId: json["merchantConfigurationId"],
      refNo: json["refNo"],
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: json["updatedAt"],
      emailMeForEveryTransaction: json["emailMeForEveryTransaction"],
      emailCustomerForEveryTransaction: json["emailCustomerForEveryTransaction"],
      defaultCurrency: json["defaultCurrency"],
      enableCardPayments: json["enableCardPayments"],
      enableUssdPayments: json["enableUSSDPayments"],
      enablePayAttitudePayments: json["enablePayAttitudePayments"],
      enableWalletPayments: json["enableWalletPayments"],
      enableBankPayments: json["enableBankPayments"],
      placeSettlementOnHoldUntil: json["placeSettlementOnHoldUntil"],
      settleToBankAccount: json["settleToBankAccount"],
      settleToWalletAccount: json["settleToWalletAccount"],
      allowCustomersToCancelSubscriptions: json["allowCustomersToCancelSubscriptions"],
      sendNotificationToBusinessEmailAddressOnly: json["sendNotificationToBusinessEmailAddressOnly"],
      sendNotificationToAllTeamMembers: json["sendNotificationToAllTeamMembers"],
      sendNotificationToSpecificUsersOnly: json["sendNotificationToSpecificUsersOnly"],
      isDeleted: json["isDeleted"],
      selectedUsersToReceiveEmailNotifications: json["selectedUsersToReceiveEmailNotifications"],
      settlementBankAccount: json["settlementBankAccount"],
      merchantSettlementBankAccountId: json["merchantSettlementBankAccountId"],
      settlementInterval: json["settlementInterval"],
      settlementType: json["settlementType"],
      transactionSettlementOption: json["transactionSettlementOption"],
      settlementAmountLimit: json["settlementAmountLimit"],
    );
  }
}
