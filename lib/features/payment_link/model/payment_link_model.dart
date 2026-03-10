// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PaymentLinkModel {
  String? merchantId;
  String? paymentLinkId;
  String? paymentLinkType;
  String? paymentLinkName;
  String? createdDate;
  String? shortUrl;
  final String? intervalType;
  String? description;
  String? status;
  int? totalCount;
  int? interval;
  int? payableAmount;
  String? paymentLinkReference;
  String? customerPaymentLink;

  //var intervalType;

  PaymentLinkModel({
    this.merchantId,
    this.paymentLinkId,
    this.paymentLinkType,
    this.paymentLinkName,
    this.description,
    this.status,
    this.totalCount,
    this.intervalType,
    this.shortUrl,
    this.interval,
    this.payableAmount,
    this.createdDate,
    this.paymentLinkReference,
    this.customerPaymentLink,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (merchantId != null) {
      result.addAll({'merchantId': merchantId});
    }

    if (paymentLinkId != null) {
      result.addAll({'paymentLinkId': paymentLinkId});
    }

    if (paymentLinkType != null) {
      result.addAll({'paymentLinkType': paymentLinkType});
    }

    if (paymentLinkName != null) {
      result.addAll({'paymentLinkName': paymentLinkType});
    }

    if (description != null) {
      result.addAll({'description': description});
    }

    if (status != null) {
      result.addAll({'status': status});
    }
    if (shortUrl != null) {
      result.addAll({'shortUrl': shortUrl});
    }

    if (totalCount != null) {
      result.addAll({'totalCount': totalCount});
    }

    if (createdDate != null) {
      result.addAll({'createdAt': createdDate});
    }

    if (interval != null) {
      result.addAll({'interval': interval});
    }

    if (intervalType != null) {
      result.addAll({'intervalType': intervalType});
    }

    if (payableAmount != null) {
      result.addAll({'payableAmount': payableAmount});
    }

    if (paymentLinkReference != null) {
      result.addAll({'paymentLinkReference': paymentLinkReference});
    }
    if (customerPaymentLink != null) {
      result.addAll({'customerPaymentLink': customerPaymentLink});
    }

    return result;
  }

  factory PaymentLinkModel.fromMap(Map<String, dynamic> map) {
    return PaymentLinkModel(
      merchantId: map['merchantId'],
      paymentLinkId: map['paymentLinkId'],
      paymentLinkType: map['paymentLinkType'],
      paymentLinkName: map['paymentLinkName'],
      description: map['description'],
      shortUrl: map['shortUrl'],
      status: map['status'],
      totalCount: map['totalCount']?.toInt(),
      createdDate: map['createdAt'],
      intervalType: map['intervalType'],
      interval: map['interval']?.toInt(),
      payableAmount: map['payableAmount']?.toInt(),
      paymentLinkReference: map['paymentLinkReference'],
      customerPaymentLink: map['customerPaymentLink'],
    );
  }

  String toJson() => json.encode(toMap());

  factory PaymentLinkModel.fromJson(String source) => PaymentLinkModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'PaymentLinkModel(merchantId: $merchantId, shortUrl : $shortUrl,  paymentLinkId: $paymentLinkId, paymentLinkType: $paymentLinkType, paymentLinkName: $paymentLinkName, createdDate: $createdDate, intervalType: $intervalType, description: $description, status: $status, totalCount: $totalCount, interval: $interval, payableAmount: $payableAmount, paymentLinkReference: $paymentLinkReference, customerPaymentLink: $customerPaymentLink)';
  }
}
