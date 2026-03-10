class SubscriptionCustomer {
  String? code;
  String? message;
  List<Data>? data;
  String? date;

  SubscriptionCustomer({this.code, this.message, this.data, this.date});

  SubscriptionCustomer.fromJson(Map<String, dynamic> json) {
    code = json['code'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['code'] = code;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['date'] = date;
    return data;
  }
}

class Data {
  String? customerSubscriptionId;
  String? merchantId;
  String? customerId;
  String? paymentLinkId;
  String? nextDueDate;
  String? subscriptionStartDate;
  String? subscriptionPaymentDate;
  String? startDateAfterFirstPayment;
  String? reference;
  String? customerSubscriptionStatus;
  bool? unsubscribed;
  String? dateUnsubscribed;
  String? reSubscriptionDate;
  String? linkExpirationDate;
  String? subscriptionStatusUpdateReason;
  String? planId;
  String? merchantKeyMode;
  int? totalChargeCount;
  int? numberOfTimesCharged;
  String? messageAfterProcessing;
  String? customerPaymentLink;
  String? paymentLinkReference;
  String? note;
  bool? linkCanExpire;
  double? totalRevenueGenerated;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? customerStatus;
  bool? customerAvoided;
  String? dateCustomerAvoided;
  int? paymentLinkAmount;

  Data(
      {this.customerSubscriptionId,
      this.merchantId,
      this.customerId,
      this.paymentLinkId,
      this.nextDueDate,
      this.subscriptionStartDate,
      this.subscriptionPaymentDate,
      this.startDateAfterFirstPayment,
      this.reference,
      this.customerSubscriptionStatus,
      this.unsubscribed,
      this.dateUnsubscribed,
      this.reSubscriptionDate,
      this.linkExpirationDate,
      this.subscriptionStatusUpdateReason,
      this.planId,
      this.merchantKeyMode,
      this.totalChargeCount,
      this.numberOfTimesCharged,
      this.messageAfterProcessing,
      this.customerPaymentLink,
      this.paymentLinkReference,
      this.note,
      this.linkCanExpire,
      this.totalRevenueGenerated,
      this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.customerStatus,
      this.customerAvoided,
      this.dateCustomerAvoided,
      this.paymentLinkAmount});

  Data.fromJson(Map<String, dynamic> json) {
    customerSubscriptionId = json['customerSubscriptionId'];
    merchantId = json['merchantId'];
    customerId = json['customerId'];
    paymentLinkId = json['paymentLinkId'];
    nextDueDate = json['nextDueDate'];
    subscriptionStartDate = json['subscriptionStartDate'];
    subscriptionPaymentDate = json['subscriptionPaymentDate'];
    startDateAfterFirstPayment = json['startDateAfterFirstPayment'];
    reference = json['reference'];
    customerSubscriptionStatus = json['customerSubscriptionStatus'];
    unsubscribed = json['unsubscribed'];
    dateUnsubscribed = json['dateUnsubscribed'];
    reSubscriptionDate = json['reSubscriptionDate'];
    linkExpirationDate = json['linkExpirationDate'];
    subscriptionStatusUpdateReason = json['subscriptionStatusUpdateReason'];
    planId = json['planId'];
    merchantKeyMode = json['merchantKeyMode'];
    totalChargeCount = json['totalChargeCount'];
    numberOfTimesCharged = json['numberOfTimesCharged'];
    messageAfterProcessing = json['messageAfterProcessing'];
    customerPaymentLink = json['customerPaymentLink'];
    paymentLinkReference = json['paymentLinkReference'];
    note = json['note'];
    linkCanExpire = json['linkCanExpire'];
    totalRevenueGenerated = json['totalRevenueGenerated'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    customerStatus = json['customerStatus'];
    customerAvoided = json['customerAvoided'];
    dateCustomerAvoided = json['dateCustomerAvoided'];
    paymentLinkAmount = json['paymentLinkAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['customerSubscriptionId'] = customerSubscriptionId;
    data['merchantId'] = merchantId;
    data['customerId'] = customerId;
    data['paymentLinkId'] = paymentLinkId;
    data['nextDueDate'] = nextDueDate;
    data['subscriptionStartDate'] = subscriptionStartDate;
    data['subscriptionPaymentDate'] = subscriptionPaymentDate;
    data['startDateAfterFirstPayment'] = startDateAfterFirstPayment;
    data['reference'] = reference;
    data['customerSubscriptionStatus'] = customerSubscriptionStatus;
    data['unsubscribed'] = unsubscribed;
    data['dateUnsubscribed'] = dateUnsubscribed;
    data['reSubscriptionDate'] = reSubscriptionDate;
    data['linkExpirationDate'] = linkExpirationDate;
    data['subscriptionStatusUpdateReason'] = subscriptionStatusUpdateReason;
    data['planId'] = planId;
    data['merchantKeyMode'] = merchantKeyMode;
    data['totalChargeCount'] = totalChargeCount;
    data['numberOfTimesCharged'] = numberOfTimesCharged;
    data['messageAfterProcessing'] = messageAfterProcessing;
    data['customerPaymentLink'] = customerPaymentLink;
    data['paymentLinkReference'] = paymentLinkReference;
    data['note'] = note;
    data['linkCanExpire'] = linkCanExpire;
    data['totalRevenueGenerated'] = totalRevenueGenerated;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['customerStatus'] = customerStatus;
    data['customerAvoided'] = customerAvoided;
    data['dateCustomerAvoided'] = dateCustomerAvoided;
    data['paymentLinkAmount'] = paymentLinkAmount;
    return data;
  }
}
