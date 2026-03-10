import 'dart:convert';

class CustomerModel {
  String? customerName;
  String? firstName;
  String? lastName;
  String? customerEmail;
  String? customerPhone;
  String? customerId;
  String? createdDate;
  int? amount;
  String? merchantId;
  String? status;
  String? channel;
  bool? customerAvoided = false;

  CustomerModel({
    this.customerEmail,
    this.firstName,
    this.lastName,
    this.customerName,
    this.amount,
    this.channel,
    this.createdDate,
    this.customerId,
    this.customerPhone,
    this.merchantId,
    this.status,
    this.customerAvoided,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (customerEmail != null) {
      result.addAll({'email': customerEmail});
    }
    if (customerId != null) {
      result.addAll({'customerId': customerId});
    }
    if (customerPhone != null) {
      result.addAll({'phoneNumber': customerPhone});
    }
    if (merchantId != null) {
      result.addAll({'merchantId': merchantId});
    }
    if (status != null) {
      result.addAll({'status': status});
    }
    if(createdDate !=null){
      result.addAll({'createdAt': createdDate});
    }
    if (firstName != null) {
      result.addAll({'firstName': firstName});
    }
    if (lastName != null) {
      result.addAll({'lastName': lastName});
    }
    if(customerAvoided != null) {
      result.addAll({'customerAvoided': customerAvoided});
    }
    return result;
  }

  factory CustomerModel.fromMap(Map<String, dynamic> map) {
    return CustomerModel(
      firstName: map['firstName'],
      lastName: map['lastName'],
      customerEmail: map['email'],
      customerId: map['customerId'],
      customerName: map['firstName' 'lastName'],
      merchantId: map['merchantId'],
      status: map['status'],
      createdDate: map['createdAt'],
      amount: map['amount'],
      channel: map['channel'],
      customerPhone: map['phoneNumber'],
      customerAvoided: map['customerAvoided'],
    );
  }

  String get fullName => "$firstName $lastName";

  String toJson() => json.encode(toMap());

  factory CustomerModel.fromJson(String source) =>
      CustomerModel.fromMap(json.decode(source));

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomerModel &&
          runtimeType == other.runtimeType &&
          customerId == other.customerId;

  @override
  int get hashCode => customerId.hashCode;
}
