import 'dart:convert';

class GetProfileModel {
  String? id;
  String? email;
  String? firstName;
  String? surname;
  String? middleName;
  String? profileImage;
  String? dateOfBirth;
  String? gender;
  String? district;
  String? address;
  String? profileId;
  String? phoneNumber;
  String? userId;
  String? state;
  String? referral;
  String? referenceCode;
  bool? smsAlertConfig;
  String? city;
  bool? corporate;
  OtherDetails? otherDetails;
  String? cacRegistrationNumber;
  String? loginId;
  


  GetProfileModel({
    this.id,
    this.email,
    this.firstName,
    this.surname,
    this.profileId,
     this.loginId,
    this.middleName,
    this.profileImage,
    this.dateOfBirth,
    this.gender,
    this.district,
    this.address,
    this.phoneNumber,
    this.userId,
    this.referral,
    this.state,
    this.referenceCode,
    this.smsAlertConfig,
    this.city,
    this.corporate,
    this.otherDetails,
    this.cacRegistrationNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'profileId': profileId,
      'firstName': firstName,
      'surname': surname,
      'middleName': middleName,
      'profileImage': profileImage,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'district': district,
      'address': address,
      'state': state,
      'phoneNumber': phoneNumber,
      'userId': userId,
      'referral': referral,
      'referenceCode': referenceCode,
      'smsAlertConfig': smsAlertConfig,
      'city': city,
      'corporate': corporate,
      'otherDetails': otherDetails?.toMap(),
    };
  }

  Map<String, dynamic> toUpdateProfileMap() {
  return {
    'profileId': profileId ?? id,
    'email': email,
    'firstName': firstName,
    'surname': surname,
    'middleName': middleName,
    'dateOfBirth': dateOfBirth,
    'gender': gender,
    'district': district,
    'address': address,
    'state': state,
    'phoneNumber': phoneNumber,
    'city': city,
  }..removeWhere((key, value) => value == null);
}

 Map<String, dynamic> toJson() {
    return toUpdateProfileMap();
  }

  factory GetProfileModel.fromMap(Map<String, dynamic> map) {
    return GetProfileModel(
      id: map['id'],
      profileId: map['id'],
      loginId: map['loginId'], 
      email: map['email'],
      firstName: map['firstName'],
      surname: map['surname'],
      middleName: map['middleName'],
      profileImage: map['profileImage'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      district: map['district'],
      address: map['address'],
      state: map['state'],
      phoneNumber: map['phoneNumber'],
      userId: map['userId'],
      referral: map['referral'],
      referenceCode: map['referenceCode'],
      smsAlertConfig: map['smsAlertConfig'],
      city: map['city'],
      corporate: map['corporate'],
      otherDetails: map['otherDetails'] == null ? OtherDetails() : OtherDetails.fromMap(map['otherDetails']),
      cacRegistrationNumber: map['cacRegistrationNumber'],
    );
  }

  //String toJson() => json.encode(toMap());

  factory GetProfileModel.fromJson(String source) => GetProfileModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'GetProfileModel(id: $id, email: $email, firstName: $firstName, surname: $surname, middleName: $middleName, profileImage: $profileImage, dateOfBirth: $dateOfBirth, gender: $gender, district: $district, address: $address, phoneNumber: $phoneNumber, userId: $userId, referral: $referral, referenceCode: $referenceCode, smsAlertConfig: $smsAlertConfig, city: $city, corporate: $corporate, otherDetails: $otherDetails)';
  }
}

class OtherDetails {
  String? organisationName;
  String? organisationEmail;
  String? organisationPhone;
  String? organizationCity;
  String? organizationAddress;
  String? organizationState;
  String? organisationType;
  String? businessType;
  bool? phoneVerified;
  bool? emailVerified;
  OtherDetails({
    this.organisationName,
    this.organisationEmail,
    this.organisationPhone,
    this.organizationCity,
    this.organizationAddress,
    this.organizationState,
    this.organisationType,
    this.businessType,
    this.phoneVerified,
    this.emailVerified,
  });

  Map<String, dynamic> toMap() {
    return {
      'organisationName': organisationName,
      'organisationEmail': organisationEmail,
      'organisationPhone': organisationPhone,
      'organizationCity': organizationCity,
      'organizationAddress': organizationAddress,
      'organizationState': organizationState,
      'organisationType': organisationType,
      'businessType': businessType,
      'phoneVerified': phoneVerified,
      'emailVerified': emailVerified,
    };
  }

  factory OtherDetails.fromMap(Map<String, dynamic> map) {
    return OtherDetails(
      organisationName: map['organisationName'],
      organisationEmail: map['organisationEmail'],
      organisationPhone: map['organisationPhone'],
      organizationCity: map['organizationCity'],
      organizationAddress: map['organizationAddress'],
      organizationState: map['organizationState'],
      organisationType: map['organisationType'],
      businessType: map['businessType'],
      phoneVerified: map['phoneVerified'],
      emailVerified: map['emailVerified'],
    );
  }

  String toJson() => json.encode(toMap());

  factory OtherDetails.fromJson(String source) => OtherDetails.fromMap(json.decode(source));

  @override
  String toString() {
    return 'OtherDetails(organisationName: $organisationName, organisationEmail: $organisationEmail, organisationPhone: $organisationPhone, organizationCity: $organizationCity, organizationAddress: $organizationAddress, organizationState: $organizationState, organisationType: $organisationType, businessType: $businessType, phoneVerified: $phoneVerified, emailVerified: $emailVerified)';
  }
}
