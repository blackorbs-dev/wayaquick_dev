// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class DirectorKyc {
  String address;
  String bvn;
  String dob;
  String email;
  String firstName;
  bool idCard;
  String idCardType;
  String idCardUrl;
  bool isIdApproved;
  String idNumber;
  String lastName;
  String lga;
  String nationality;
  String nextOfKinAddress;
  String nextOfKinEmail;
  String nextOfKinFirstName;
  String nextOfKinLastName;
  String nextOfKinPhone;
  String otherName;
  int ownershipCut;
  bool passport;
  String passportUrl;
  String phone;
  String state;
  bool utilityHouse;
  String utilityHouseUrl;
  bool utilityOffice;
  String utilityOfficeUrl;

  DirectorKyc({
    required this.address,
    required this.bvn,
    required this.dob,
    required this.email,
    required this.firstName,
    required this.idCard,
    required this.idCardType,
    required this.idCardUrl,
    required this.isIdApproved,
    required this.idNumber,
    required this.lastName,
    required this.lga,
    required this.nationality,
    required this.nextOfKinAddress,
    required this.nextOfKinEmail,
    required this.nextOfKinFirstName,
    required this.nextOfKinLastName,
    required this.nextOfKinPhone,
    required this.otherName,
    required this.ownershipCut,
    required this.passport,
    required this.passportUrl,
    required this.phone,
    required this.state,
    required this.utilityHouse,
    required this.utilityHouseUrl,
    required this.utilityOffice,
    required this.utilityOfficeUrl,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'bvn': bvn,
      'dob': dob,
      'email': email,
      'firstName': firstName,
      'idCard': idCard,
      'idCardType': idCardType,
      'idCardUrl': idCardUrl,
      'isIdApproved': isIdApproved,
      'idNumber': idNumber,
      'lastName': lastName,
      'lga': lga,
      'nationality': nationality,
      'nextOfKinAddress': nextOfKinAddress,
      'nextOfKinEmail': nextOfKinEmail,
      'nextOfKinFirstName': nextOfKinFirstName,
      'nextOfKinLastName': nextOfKinLastName,
      'nextOfKinPhone': nextOfKinPhone,
      'otherName': otherName,
      'ownershipCut': ownershipCut,
      'passport': passport,
      'passportUrl': passportUrl,
      'phone': phone,
      'state': state,
      'utilityHouse': utilityHouse,
      'utilityHouseUrl': utilityHouseUrl,
      'utilityOffice': utilityOffice,
      'utilityOfficeUrl': utilityOfficeUrl,
    };
  }

  // factory DirectorKyc.fromMap(Map<String, dynamic> map) {
  //   return DirectorKyc(
  //     address: map['address'] as String,
  //     bvn: map['bvn'] as String,
  //     dob: map['dob'] as String,
  //     email: map['email'] as String,
  //     firstName: map['firstName'] as String,
  //     idCard: map['idCard'] as bool,
  //     idCardType: map['idCardType'] as String,
  //     idCardUrl: map['idCardUrl'] as String,
  //     lastName: map['lastName'] as String,
  //     lga: map['lga'] as String,
  //     nationality: map['nationality'] as String,
  //     nextOfKinAddress: map['nextOfKinAddress'] as String,
  //     nextOfKinEmail: map['nextOfKinEmail'] as String,
  //     nextOfKinFirstName: map['nextOfKinFirstName'] as String,
  //     nextOfKinLastName: map['nextOfKinLastName'] as String,
  //     nextOfKinPhone: map['nextOfKinPhone'] as String,
  //     otherName: map['otherName'] as String,
  //     ownershipCut: map['ownershipCut'] as int,
  //     passport: map['passport'] as bool,
  //     passportUrl: map['passportUrl'] as String,
  //     phone: map['phone'] as String,
  //     state: map['state'] as String,
  //     utilityHouse: map['utilityHouse'] as bool,
  //     utilityHouseUrl: map['utilityHouseUrl'] as String,
  //     utilityOffice: map['utilityOffice'] as bool,
  //     utilityOfficeUrl: map['utilityOfficeUrl'] as String,
  //   );
  // }

  String toJson() => json.encode(toMap());

  // factory DirectorKyc.fromJson(String source) => DirectorKyc.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'DirectorKyc(address: $address, bvn: $bvn, dob: $dob, email: $email, firstName: $firstName, idCard: $idCard, idCardType: $idCardType, idCardUrl: $idCardUrl, isIdApproved: $isIdApproved, idNumber: $idNumber, lastName: $lastName, lga: $lga, nationality: $nationality, nextOfKinAddress: $nextOfKinAddress, nextOfKinEmail: $nextOfKinEmail, nextOfKinFirstName: $nextOfKinFirstName, nextOfKinLastName: $nextOfKinLastName, nextOfKinPhone: $nextOfKinPhone, otherName: $otherName, ownershipCut: $ownershipCut, passport: $passport, passportUrl: $passportUrl, phone: $phone, state: $state, utilityHouse: $utilityHouse, utilityHouseUrl: $utilityHouseUrl, utilityOffice: $utilityOffice, utilityOfficeUrl: $utilityOfficeUrl)';
  }
}
