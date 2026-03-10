import 'dart:convert';

class SubscriptionModel {

  String? customerId;
  String? customerPaymentLink;
  String? customerSubscriptionId;
  String? merchantId;
  String? note;
  String? paymentLinkId;
  String? paymentLinkReference;
  String? planId;
  String? reference;
  String? status;
  int? totalChargeCount;
  String? subscriptionStatusUpdateReason;
  int? totalRevenueGenerated;
  String? subscriptionPaymentDate;
  String? subscriptionStartDate;
  String? startDateAfterFirstPayment;
  String? linkExpirationDate;
  String? createdAt;
  int? numberOfTimesCharged;

  SubscriptionModel({
    this.customerId,
    this.customerPaymentLink,
    this.customerSubscriptionId,
    this.merchantId,
    this.note,
    this.paymentLinkId,
    this.paymentLinkReference,
    this.planId,
    this.reference,
    this.status,
    this.totalChargeCount,
    this.subscriptionStatusUpdateReason,
    this.totalRevenueGenerated,
    this.subscriptionPaymentDate,
    this.subscriptionStartDate,
    this.startDateAfterFirstPayment,
    this.linkExpirationDate,
    this.createdAt,
    this.numberOfTimesCharged,
});

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    if(customerId !=null){
      result.addAll({'customerId': customerId});
    }
    if(customerPaymentLink !=null){
      result.addAll({'customerPaymentLink': customerPaymentLink});
    }
    if(customerSubscriptionId !=null){
      result.addAll({'customerSubscriptionId': customerSubscriptionId});
    }
    if(merchantId !=null){
      result.addAll({'merchantId': merchantId});
    }
    if(note !=null){
      result.addAll({'note': note});
    }
    if(paymentLinkId !=null){
      result.addAll({'paymentLinkId': paymentLinkId});
    }
    if(paymentLinkReference !=null){
      result.addAll({'paymentLinkReference': paymentLinkReference});
    }
    if(planId !=null){
      result.addAll({'planId': planId});
    }
    if(reference !=null){
      result.addAll({'reference': reference});
    }
    if(status !=null){
      result.addAll({'status': status});
    }
    if(totalChargeCount !=null){
      result.addAll({'totalChargeCount': totalChargeCount});
    }
    if(subscriptionStatusUpdateReason !=null){
      result.addAll({'subscriptionStatusUpdateReason': subscriptionStatusUpdateReason});
    }
    if(totalRevenueGenerated !=null) {
      result.addAll({'totalRevenueGenerated': totalRevenueGenerated});
    }
    if(subscriptionPaymentDate !=null){
      result.addAll({'subscriptionPaymentDate': subscriptionPaymentDate});
    }
    if(subscriptionStartDate !=null){
      result.addAll({'subscriptionStartDate': subscriptionStartDate});
    }
    if(startDateAfterFirstPayment !=null){
      result.addAll({'startDateAfterFirstPayment': startDateAfterFirstPayment});
    }
    if(linkExpirationDate != null) {
      result.addAll({'linkExpirationDate': linkExpirationDate});
    }
    if(createdAt !=null) {
      result.addAll({'createdAt': createdAt});
    }
    if(numberOfTimesCharged !=null){
      result.addAll({'numberOfTimesCharged': numberOfTimesCharged});
    }

    return result;

  }

  factory SubscriptionModel.fromMap(Map<String, dynamic> map) {
    return SubscriptionModel(
      customerId: map['customerId'],
      customerPaymentLink: map['customerPaymentLink'],
      customerSubscriptionId: map['customerSubscriptionId'],
      merchantId: map['merchantId'],
      note: map['note'],
      paymentLinkId: map['paymentLinkId'],
      paymentLinkReference: map['paymentLinkReference'],
      planId: map['planId'],
      reference: map['reference'],
      status: map['status'],
      totalChargeCount: map['totalChargeCount'],
      subscriptionStatusUpdateReason: map['subscriptionStatusUpdateReason'],
      totalRevenueGenerated: map['totalRevenueGenerated'],
      subscriptionPaymentDate: map['subscriptionPaymentDate'],
      subscriptionStartDate: map['subscriptionStartDate'],
      startDateAfterFirstPayment: map['startDateAfterFirstPayment'],
      linkExpirationDate: map['linkExpirationDate'],
      createdAt: map['createdAt'],
      numberOfTimesCharged: map['numberOfTimesCharged'],
    );

  }

  String toJson() => json.encode(toMap());

  factory SubscriptionModel.fromJson(String source) => SubscriptionModel.fromMap(json.decode(source));

}





