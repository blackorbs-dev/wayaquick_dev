
import 'dart:convert';

class UserModel {
  int? id;
  String? email;
  bool? isEmailVerified;
  String? phoneNumber;
  String? merchantId;
  String? merchantName; 
  String? firstName;
  String? lastName;
  bool? isAdmin;
  bool? isPhoneVerified;
  bool? isAccountLocked;
  bool? isAccountExpired;
  bool? isCredentialsExpired;
  bool? isActive;
  bool? isAccountDeleted;
  String? referenceCode;
  bool? pinCreated;
  bool? isCorporate;
  String? gender;
  String? middleName;
  String? dateOfBirth;
  String? profileImage;
  String? district;
  String? address;
  String? city;
  String? state;
  String? createdAt;
  List<String>? roles;
  List<String>? permits;
  List<String>? links;
  UserModel({
    this.id,
    this.email,
    this.isEmailVerified,
    this.phoneNumber,
    this.merchantId,
    this.merchantName,
    this.firstName,
    this.lastName,
    this.isAdmin,
    this.isPhoneVerified,
    this.isAccountLocked,
    this.isAccountExpired,
    this.isCredentialsExpired,
    this.isActive,
    this.isAccountDeleted,
    this.referenceCode,
    this.pinCreated,
    this.isCorporate,
    this.gender,
    this.middleName,
    this.dateOfBirth,
    this.profileImage,
    this.district,
    this.address,
    this.city,
    this.state,
    this.createdAt,
    this.roles,
    this.permits,
    this.links,
  });

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (id != null) {
      result.addAll({'id': id});
    }
    if (email != null) {
      result.addAll({'email': email});
    }
    if (isEmailVerified != null) {
      result.addAll({'isEmailVerified': isEmailVerified});
    }
    if(merchantId != null) {
      result.addAll({'merchantId': merchantId});
    }
    if (phoneNumber != null) {
      result.addAll({'phoneNumber': phoneNumber});
    }
    if (firstName != null) {
      result.addAll({'firstName': firstName});
    }
    if (lastName != null) {
      result.addAll({'lastName': lastName});
    }
    if (isAdmin != null) {
      result.addAll({'isAdmin': isAdmin});
    }
    if (isPhoneVerified != null) {
      result.addAll({'isPhoneVerified': isPhoneVerified});
    }
    if (isAccountLocked != null) {
      result.addAll({'isAccountLocked': isAccountLocked});
    }
    if (isAccountExpired != null) {
      result.addAll({'isAccountExpired': isAccountExpired});
    }
    if (isCredentialsExpired != null) {
      result.addAll({'isCredentialsExpired': isCredentialsExpired});
    }
    if (isActive != null) {
      result.addAll({'isActive': isActive});
    }
    if (isAccountDeleted != null) {
      result.addAll({'isAccountDeleted': isAccountDeleted});
    }
    if (referenceCode != null) {
      result.addAll({'referenceCode': referenceCode});
    }
    if (pinCreated != null) {
      result.addAll({'pinCreated': pinCreated});
    }
    if (isCorporate != null) {
      result.addAll({'isCorporate': isCorporate});
    }
    if (gender != null) {
      result.addAll({'gender': gender});
    }
    if (middleName != null) {
      result.addAll({'middleName': middleName});
    }
    if (dateOfBirth != null) {
      result.addAll({'dateOfBirth': dateOfBirth});
    }
    if (profileImage != null) {
      result.addAll({'profileImage': profileImage});
    }
    if (district != null) {
      result.addAll({'district': district});
    }
    if (address != null) {
      result.addAll({'address': address});
    }
    if (city != null) {
      result.addAll({'city': city});
    }
    if (state != null) {
      result.addAll({'state': state});
    }
    if (createdAt != null) {
      result.addAll({'createdAt': createdAt});
    }
    // if (roles != null) {
    //   result.addAll({'roles': roles});
    // }
    // if (permits != null) {
    //   result.addAll({'permits': permits});
    // }
    // if (links != null) {
    //   result.addAll({'links': links});
    // }

    return result;
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id']?.toInt(),
      email: map['email'],
      isEmailVerified: map['isEmailVerified'],
      phoneNumber: map['phoneNumber'],
      merchantId: map['merchantId'],
      firstName: map['firstName'],
      lastName: map['lastName'],
      isAdmin: map['isAdmin'],
      isPhoneVerified: map['isPhoneVerified'],
      isAccountLocked: map['isAccountLocked'],
      isAccountExpired: map['isAccountExpired'],
      isCredentialsExpired: map['isCredentialsExpired'],
      isActive: map['isActive'],
      isAccountDeleted: map['isAccountDeleted'],
      referenceCode: map['referenceCode'],
      pinCreated: map['pinCreated'],
      isCorporate: map['isCorporate'],
      gender: map['gender'],
      middleName: map['middleName'],
      dateOfBirth: map['dateOfBirth'],
      profileImage: map['profileImage'],
      district: map['district'],
      address: map['address'],
      city: map['city'],
      state: map['state'],
      createdAt: map['createdAt'],
      // roles: List<String>.from(map['roles']),
      // permits: List<String>.from(map['permits']),
      // links: List<String>.from(map['links']),
    );
  }

  factory UserModel.fromMap2(Map<String, dynamic> map) {

    return UserModel(
      id:int.parse( map['id']),
      email: map['email'] ?? '',
      isEmailVerified: map['emailVerified'] ?? '',
      isPhoneVerified: map['phoneVerified'],
      phoneNumber: map['phoneNumber'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['surname'] ?? '',
      merchantId: map['merchantId'],
      isAdmin: map['admin'] ?? false,
      referenceCode: map['referenceCode'] ?? '',
      // pinCreated: map['pinCreated'] ?? false,
      // isCorporate: map['corporate'] ?? '',
      // roles: List<String>.from(map['roles']),
      // permits: List<String>.from(map['permits']),
      //
      // isPhoneVerified: map['isPhoneVerified'],
      // isAccountLocked: map['isAccountLocked'],
      // isAccountExpired: map['isAccountExpired'],
      // isCredentialsExpired: map['isCredentialsExpired'],
      // isActive: map['isActive'],
      // isAccountDeleted: map['isAccountDeleted'],
      // gender: map['gender'],
      // middleName: map['middleName'],
      // dateOfBirth: map['dateOfBirth'],
      // profileImage: map['profileImage'],
      // district: map['district'],
      // address: map['address'],
      // city: map['city'],
      // state: map['state'],
      // createdAt: map['createdAt'],
      // links: List<String>.from(map['links']),
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, merchantId: $merchantId, isEmailVerified: $isEmailVerified, phoneNumber: $phoneNumber, firstName: $firstName, lastName: $lastName, isAdmin: $isAdmin, isPhoneVerified: $isPhoneVerified, isAccountLocked: $isAccountLocked, isAccountExpired: $isAccountExpired, isCredentialsExpired: $isCredentialsExpired, isActive: $isActive, isAccountDeleted: $isAccountDeleted, referenceCode: $referenceCode, pinCreated: $pinCreated, isCorporate: $isCorporate, gender: $gender, middleName: $middleName, dateOfBirth: $dateOfBirth, profileImage: $profileImage, district: $district, address: $address, city: $city, state: $state, createdAt: $createdAt)';
  }
}

