class SubscriptionsModel {
  SubscriptionsModel({
    String? customerSubscriptionId,
    String? merchantId,
    String? customerId,
    String? paymentLinkId,
    dynamic updatedAt,
    dynamic modifiedBy,
    bool? deleted,
    dynamic deletedBy,
    dynamic dateDeleted,
    dynamic nextDueDate,
    dynamic subscriptionStartDate,
    dynamic subscriptionPaymentDate,
    String? startDateAfterFirstPayment,
    String? createdAt,
    num? createdBy,
    String? reference,
    String? status,
    String? firstName,
    String? lastName,
    String? email,
    bool? unsubscribed,
    dynamic dateUnsubscribed,
    dynamic reSubscriptionDate,
    String? linkExpirationDate,
    dynamic subscriptionStatusUpdateReason,
    String? planId,
    String? merchantKeyMode,
    num? totalChargeCount,
    num? numberOfTimesCharged,
    dynamic messageAfterProcessing,
    String? customerPaymentLink,
  }) {
    _firstName = firstName;
    _email = email;
    _lastName = lastName;
    _customerSubscriptionId = customerSubscriptionId;
    _merchantId = merchantId;
    _customerId = customerId;
    _paymentLinkId = paymentLinkId;
    _updatedAt = updatedAt;
    _modifiedBy = modifiedBy;
    _deleted = deleted;
    _deletedBy = deletedBy;
    _dateDeleted = dateDeleted;
    _nextDueDate = nextDueDate;
    _subscriptionStartDate = subscriptionStartDate;
    _subscriptionPaymentDate = subscriptionPaymentDate;
    _startDateAfterFirstPayment = startDateAfterFirstPayment;
    _createdAt = createdAt;
    _createdBy = createdBy;
    _reference = reference;
    _status = status;
    _unsubscribed = unsubscribed;
    _dateUnsubscribed = dateUnsubscribed;
    _reSubscriptionDate = reSubscriptionDate;
    _linkExpirationDate = linkExpirationDate;
    _subscriptionStatusUpdateReason = subscriptionStatusUpdateReason;
    _planId = planId;
    _merchantKeyMode = merchantKeyMode;
    _totalChargeCount = totalChargeCount;
    _numberOfTimesCharged = numberOfTimesCharged;
    _messageAfterProcessing = messageAfterProcessing;
    _customerPaymentLink = customerPaymentLink;
  }

  SubscriptionsModel.fromJson(dynamic json) {
    _customerSubscriptionId = json['customerSubscriptionId'];
    _merchantId = json['merchantId'];
    _customerId = json['customerId'];
    _paymentLinkId = json['paymentLinkId'];
    _updatedAt = json['updatedAt'];
    _modifiedBy = json['modifiedBy'];
    _deleted = json['deleted'];
    _deletedBy = json['deletedBy'];
    _dateDeleted = json['dateDeleted'];
    _nextDueDate = json['nextDueDate'];
    _subscriptionStartDate = json['subscriptionStartDate'];
    _subscriptionPaymentDate = json['subscriptionPaymentDate'];
    _startDateAfterFirstPayment = json['startDateAfterFirstPayment'];
    _createdAt = json['createdAt'];
    _createdBy = json['createdBy'];
    _reference = json['reference'];
    _status = json['status'];
    _firstName = json['firstName'];
    _email = json['email'];
    _lastName = json['lastName'];
    _status = json['status'];
    _status = json['status'];
    _unsubscribed = json['unsubscribed'];
    _dateUnsubscribed = json['dateUnsubscribed'];
    _reSubscriptionDate = json['reSubscriptionDate'];
    _linkExpirationDate = json['linkExpirationDate'];
    _subscriptionStatusUpdateReason = json['subscriptionStatusUpdateReason'];
    _planId = json['planId'];
    _merchantKeyMode = json['merchantKeyMode'];
    _totalChargeCount = json['totalChargeCount'];
    _numberOfTimesCharged = json['numberOfTimesCharged'];
    _messageAfterProcessing = json['messageAfterProcessing'];
    _customerPaymentLink = json['customerPaymentLink'];
  }
  String? _firstName;
  String? _email;
  String? _lastName;
  String? _customerSubscriptionId;
  String? _merchantId;
  String? _customerId;
  String? _paymentLinkId;
  dynamic _updatedAt;
  dynamic _modifiedBy;
  bool? _deleted;
  dynamic _deletedBy;
  dynamic _dateDeleted;
  dynamic _nextDueDate;
  dynamic _subscriptionStartDate;
  dynamic _subscriptionPaymentDate;
  String? _startDateAfterFirstPayment;
  String? _createdAt;
  num? _createdBy;
  String? _reference;
  String? _status;
  bool? _unsubscribed;
  dynamic _dateUnsubscribed;
  dynamic _reSubscriptionDate;
  String? _linkExpirationDate;
  dynamic _subscriptionStatusUpdateReason;
  String? _planId;
  String? _merchantKeyMode;
  num? _totalChargeCount;
  num? _numberOfTimesCharged;
  dynamic _messageAfterProcessing;
  String? _customerPaymentLink;
  SubscriptionsModel copyWith({
    String? customerSubscriptionId,
    String? merchantId,
    String? customerId,
    String? paymentLinkId,
    dynamic updatedAt,
    dynamic modifiedBy,
    bool? deleted,
    dynamic deletedBy,
    dynamic dateDeleted,
    dynamic nextDueDate,
    dynamic subscriptionStartDate,
    dynamic subscriptionPaymentDate,
    String? startDateAfterFirstPayment,
    String? createdAt,
    num? createdBy,
    String? reference,
    String? firstName,
    String? email,
    String? lastName,
    String? status,
    bool? unsubscribed,
    dynamic dateUnsubscribed,
    dynamic reSubscriptionDate,
    String? linkExpirationDate,
    dynamic subscriptionStatusUpdateReason,
    String? planId,
    String? merchantKeyMode,
    num? totalChargeCount,
    num? numberOfTimesCharged,
    dynamic messageAfterProcessing,
    String? customerPaymentLink,
  }) =>
      SubscriptionsModel(
        customerSubscriptionId:
            customerSubscriptionId ?? _customerSubscriptionId,
        merchantId: merchantId ?? _merchantId,
        customerId: customerId ?? _customerId,
        paymentLinkId: paymentLinkId ?? _paymentLinkId,
        updatedAt: updatedAt ?? _updatedAt,
        modifiedBy: modifiedBy ?? _modifiedBy,
        deleted: deleted ?? _deleted,
        deletedBy: deletedBy ?? _deletedBy,
        dateDeleted: dateDeleted ?? _dateDeleted,
        nextDueDate: nextDueDate ?? _nextDueDate,
        subscriptionStartDate: subscriptionStartDate ?? _subscriptionStartDate,
        subscriptionPaymentDate:
            subscriptionPaymentDate ?? _subscriptionPaymentDate,
        startDateAfterFirstPayment:
            startDateAfterFirstPayment ?? _startDateAfterFirstPayment,
        createdAt: createdAt ?? _createdAt,
        createdBy: createdBy ?? _createdBy,
        reference: reference ?? _reference,
        status: status ?? _status,
        unsubscribed: unsubscribed ?? _unsubscribed,
        dateUnsubscribed: dateUnsubscribed ?? _dateUnsubscribed,
        reSubscriptionDate: reSubscriptionDate ?? _reSubscriptionDate,
        linkExpirationDate: linkExpirationDate ?? _linkExpirationDate,
        subscriptionStatusUpdateReason:
            subscriptionStatusUpdateReason ?? _subscriptionStatusUpdateReason,
        planId: planId ?? _planId,
        firstName: firstName ?? _firstName,
        email: email ?? _email,
        lastName: lastName ?? _lastName,
        merchantKeyMode: merchantKeyMode ?? _merchantKeyMode,
        totalChargeCount: totalChargeCount ?? _totalChargeCount,
        numberOfTimesCharged: numberOfTimesCharged ?? _numberOfTimesCharged,
        messageAfterProcessing:
            messageAfterProcessing ?? _messageAfterProcessing,
        customerPaymentLink: customerPaymentLink ?? _customerPaymentLink,
      );
  String? get customerSubscriptionId => _customerSubscriptionId;
  String? get merchantId => _merchantId;
  String? get customerId => _customerId;
  String? get paymentLinkId => _paymentLinkId;
  dynamic get updatedAt => _updatedAt;
  dynamic get modifiedBy => _modifiedBy;
  bool? get deleted => _deleted;
  dynamic get deletedBy => _deletedBy;
  dynamic get dateDeleted => _dateDeleted;
  dynamic get nextDueDate => _nextDueDate;
  dynamic get subscriptionStartDate => _subscriptionStartDate;
  dynamic get subscriptionPaymentDate => _subscriptionPaymentDate;
  String? get startDateAfterFirstPayment => _startDateAfterFirstPayment;
  String? get createdAt => _createdAt;
  num? get createdBy => _createdBy;
  String? get reference => _reference;
  String? get status => _status;
  bool? get unsubscribed => _unsubscribed;
  dynamic get dateUnsubscribed => _dateUnsubscribed;
  dynamic get reSubscriptionDate => _reSubscriptionDate;
  String? get linkExpirationDate => _linkExpirationDate;
  dynamic get subscriptionStatusUpdateReason => _subscriptionStatusUpdateReason;
  String? get planId => _planId;
  String? get lastName => _lastName;
  String? get email => _email;
  String? get firstName => _firstName;
  String? get merchantKeyMode => _merchantKeyMode;
  num? get totalChargeCount => _totalChargeCount;
  num? get numberOfTimesCharged => _numberOfTimesCharged;
  dynamic get messageAfterProcessing => _messageAfterProcessing;
  String? get customerPaymentLink => _customerPaymentLink;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['customerSubscriptionId'] = _customerSubscriptionId;
    map['merchantId'] = _merchantId;
    map['customerId'] = _customerId;
    map['paymentLinkId'] = _paymentLinkId;
    map['updatedAt'] = _updatedAt;
    map['modifiedBy'] = _modifiedBy;
    map['deleted'] = _deleted;
    map['deletedBy'] = _deletedBy;
    map['dateDeleted'] = _dateDeleted;
    map['nextDueDate'] = _nextDueDate;
    map['subscriptionStartDate'] = _subscriptionStartDate;
    map['subscriptionPaymentDate'] = _subscriptionPaymentDate;
    map['startDateAfterFirstPayment'] = _startDateAfterFirstPayment;
    map['createdAt'] = _createdAt;
    map['createdBy'] = _createdBy;
    map['reference'] = _reference;
    map['status'] = _status;
    map['unsubscribed'] = _unsubscribed;
    map['dateUnsubscribed'] = _dateUnsubscribed;
    map['reSubscriptionDate'] = _reSubscriptionDate;
    map['linkExpirationDate'] = _linkExpirationDate;
    map['subscriptionStatusUpdateReason'] = _subscriptionStatusUpdateReason;
    map['planId'] = _planId;
    map['firstName'] = firstName;
    map['email'] = email;
    map['lastName'] = lastName;
    map['merchantKeyMode'] = _merchantKeyMode;
    map['totalChargeCount'] = _totalChargeCount;
    map['numberOfTimesCharged'] = _numberOfTimesCharged;
    map['messageAfterProcessing'] = _messageAfterProcessing;
    map['customerPaymentLink'] = _customerPaymentLink;
    return map;
  }

  static List<SubscriptionsModel> listFromJson(List? list) {
    if (list == null) return [];
    if (list.isEmpty) return [];
    return list.map((item) => SubscriptionsModel.fromJson(item)).toList();
  }
}
