// ignore_for_file: public_member_api_docs, sort_constructors_first
// To parse this JSON data, do
//
//     final registrationModel = registrationModelFromJson(jsonString);

import 'dart:convert';

class RegistrationModel {
  String? accessType;
  bool? admin;
  String? businessRegDate;
  String? businessType;
  bool? cacAccount;
  String? bvn;
  String? cacRegNo;
  String? email;
  String? firstName;
  String? officeAddress;
  String? orgEmail;
  String? orgName;
  String? orgPhone;
  String? orgType;
  String? password;
  String? phoneNumber;
  String? referenceCode;
  String? roleName;
  String? support;
  String? surname;
  String? url;
  bool? ussd;
  String? wayaBankPayPosGram;

  RegistrationModel({
    this.accessType,
    this.admin,
    this.businessRegDate,
    this.businessType,
    this.cacAccount,
    this.cacRegNo,
    this.bvn,
    this.email,
    this.firstName,
    this.officeAddress,
    this.orgEmail,
    this.orgName,
    this.orgPhone,
    this.orgType,
    this.password,
    this.phoneNumber,
    this.referenceCode,
    this.roleName,
    this.support,
    this.surname,
    this.url,
    this.ussd,
    this.wayaBankPayPosGram,
  });

  RegistrationModel copyWith({
    String? accessType,
    bool? admin,
    String? businessRegDate,
    String? businessType,
    bool? cacAccount,
    String? cacRegNo,
    String? email,
    String? firstName,
    String? orgEmail,
    String? bvn,
    String? orgName,
    String? orgPhone,
    String? orgType,
    String? password,
    String? phoneNumber,
    String? referenceCode,
    String? roleName,
    String? state,
    String? surname,
    String? url,
    bool? ussd,
    String? wayaBankPayPosGram,
  }) =>
      RegistrationModel(
        accessType: accessType ?? this.accessType,
        admin: admin ?? this.admin,
        businessRegDate: businessRegDate ?? this.businessRegDate,
        businessType: businessType ?? this.businessType,
        cacAccount: cacAccount ?? this.cacAccount,
        cacRegNo: cacRegNo ?? this.cacRegNo,
        email: email ?? this.email,
        bvn: bvn ?? this.bvn,
        firstName: firstName ?? this.firstName,
        officeAddress: officeAddress ?? officeAddress,
        orgEmail: orgEmail ?? this.orgEmail,
        orgName: orgName ?? this.orgName,
        orgPhone: orgPhone ?? this.orgPhone,
        orgType: orgType ?? this.orgType,
        password: password ?? this.password,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        referenceCode: referenceCode ?? this.referenceCode,
        roleName: roleName ?? this.roleName,
        support: support ?? support,
        surname: surname ?? this.surname,
        url: url ?? this.url,
        ussd: ussd ?? this.ussd,
        wayaBankPayPosGram: wayaBankPayPosGram ?? this.wayaBankPayPosGram,
      );

  factory RegistrationModel.fromRawJson(String str) => RegistrationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RegistrationModel.fromJson(Map<String, dynamic> json) => RegistrationModel(
        accessType: json["accessType"],
        admin: json["admin"],
        businessRegDate: json["businessRegDate"],
        businessType: json["businessType"],
        bvn: json["bvn"],
        cacAccount: json["cacAccount"],
        cacRegNo: json["cacRegNo"],
        email: json["email"],
        firstName: json["firstName"],
        officeAddress: json["officeAddress"],
        orgEmail: json["orgEmail"],
        orgName: json["orgName"],
        orgPhone: json["orgPhone"],
        orgType: json["orgType"],
        password: json["password"],
        phoneNumber: json["phoneNumber"],
        referenceCode: json["referenceCode"],
        roleName: json["roleName"],
        support: json["supportCode"],
        surname: json["surname"],
        url: json["url"],
        ussd: json["ussd"],
        wayaBankPayPosGram: json["wayaBankPayPosGram"],
      );

  Map<String, dynamic> toJson() => {
        // "accessType": accessType,
        // "admin": admin,
        // "businessRegDate": businessRegDate,
        // "businessType": businessType,
        // "cacAccount": cacAccount,
        // "cacRegNo": cacRegNo,
        "email": email,
        // "bvn": bvn,
        "firstName": firstName,
        // "officeAddress": officeAddress,
        // "orgEmail": orgEmail,
        "orgName": orgName,
        // "orgPhone": orgPhone,
        // "orgType": orgType,
        "password": password,
        "phoneNumber": phoneNumber,
        "referenceCode": referenceCode,
        // "roleName": roleName,
        "supportCode": support,
        "surname": surname,
        // "url": url,
        // "ussd": ussd,
        // "wayaBankPayPosGram": wayaBankPayPosGram,
      };

  @override
  String toString() {
    return 'RegistrationModel(accessType: $accessType, admin: $admin, businessRegDate: $businessRegDate, businessType: $businessType, cacAccount: $cacAccount, cacRegNo: $cacRegNo, email: $email, firstName: $firstName,officeAddress: $officeAddress, orgEmail: $orgEmail, orgName: $orgName, orgPhone: $orgPhone, orgType: $orgType, password: $password, phoneNumber: $phoneNumber, referenceCode: $referenceCode, roleName: $roleName, surname: $surname, url: $url, ussd: $ussd, wayaBankPayPosGram: $wayaBankPayPosGram)';
  }
}
