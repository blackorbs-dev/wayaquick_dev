import 'dart:convert';

LoginModel? loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel? data) => json.encode(data!.toJson());

class LoginModel {
  LoginModel({
    this.tokenAge,
    this.merchantId,
    this.corporate,
    this.roles,
    this.pinCreated,
    this.userLocation,
    this.privilege,
    this.transactionLimit,
    this.user,
    this.token,
    this.passwordAge,
  });

  int? tokenAge;
  String? merchantId;
  bool? corporate;
  List<String?>? roles;
  bool? pinCreated;
  String? userLocation;
  List<String?>? privilege;
  double? transactionLimit;
  User? user;
  String? token;
  int? passwordAge;

  factory LoginModel.fromJson(Map<dynamic, dynamic> json) => LoginModel(
    tokenAge: json["tokenAge"],
    merchantId: json["merchantId"],
    corporate: json["corporate"],
    roles: List<String?>.from(json["roles"]!.map((x) => x)),
    pinCreated: json["pinCreated"],
    userLocation: json["userLocation"],
    privilege: List<String?>.from(json["privilege"]!.map((x) => x)),
    transactionLimit: json["transactionLimit"],
    user: User.fromJson(json["user"]),
    token: json["token"],
    passwordAge: json["passwordAge"],
  );

  Map<dynamic, dynamic> toJson() => {
    "tokenAge": tokenAge,
    "merchantId": merchantId,
    "corporate": corporate,
    "roles": List<dynamic>.from(roles!.map((x) => x)),
    "pinCreated": pinCreated,
    "userLocation": userLocation,
    "privilege": List<dynamic>.from(privilege!.map((x) => x)),
    "transactionLimit": transactionLimit,
    "user": user!.toJson(),
    "token": token,
    "passwordAge": passwordAge,
  };
}

class User {
  User({
    this.lastName,
    this.gender,
    this.city,
    this.roles,
    this.profileImage,
    this.isActive,
    this.isEmailVerified,
    this.createdAt,
    this.merchantId,
    this.isAccountDeleted,
    this.isCorporate,
    this.links,
    this.id,
    this.state,
    this.email,
    this.isPhoneVerified,
    this.address,
    this.pinCreated,
    this.dateOfBirth,
    this.isAdmin,
    this.isAccountExpired,
    this.firstName,
    this.isCredentialsExpired,
    this.phoneNumber,
    this.permits,
    this.district,
    this.middleName,
    this.isAccountLocked,
    this.referenceCode,
  });

  String? lastName;
  String? gender;
  String? city;
  List<String?>? roles;
  String? profileImage;
  bool? isActive;
  bool? isEmailVerified;
  String? createdAt;
  String? merchantId;
  bool? isAccountDeleted;
  bool? isCorporate;
  List<dynamic>? links;
  int? id;
  String? state;
  String? email;
  bool? isPhoneVerified;
  String? address;
  bool? pinCreated;
  DateTime? dateOfBirth;
  bool? isAdmin;
  bool? isAccountExpired;
  String? firstName;
  bool? isCredentialsExpired;
  String? phoneNumber;
  List<String?>? permits;
  String? district;
  String? middleName;
  bool? isAccountLocked;
  String? referenceCode;

  factory User.fromJson(Map<dynamic, dynamic> json) => User(
    lastName: json["lastName"],
    gender: json["gender"],
    city: json["city"],
    roles: List<String?>.from(json["roles"]!.map((x) => x)),
    profileImage: json["profileImage"],
    isActive: json["isActive"],
    isEmailVerified: json["isEmailVerified"],
    createdAt: json["createdAt"],
    merchantId: json["merchantId"],
    isAccountDeleted: json["isAccountDeleted"],
    isCorporate: json["isCorporate"],
    links: List<dynamic>.from(json["links"]!.map((x) => x)),
    id: json["id"],
    state: json["state"],
    email: json["email"],
    isPhoneVerified: json["isPhoneVerified"],
    address: json["address"],
    pinCreated: json["pinCreated"],
    dateOfBirth: DateTime.parse(json["dateOfBirth"]),
    isAdmin: json["isAdmin"],
    isAccountExpired: json["isAccountExpired"],
    firstName: json["firstName"],
    isCredentialsExpired: json["isCredentialsExpired"],
    phoneNumber: json["phoneNumber"],
    permits: List<String?>.from(json["permits"]!.map((x) => x)),
    district: json["district"],
    middleName: json["middleName"],
    isAccountLocked: json["isAccountLocked"],
    referenceCode: json["referenceCode"],
  );

  Map<dynamic, dynamic> toJson() => {
    "lastName": lastName,
    "gender": gender,
    "city": city,
    "roles": List<dynamic>.from(roles!.map((x) => x)),
    "profileImage": profileImage,
    "isActive": isActive,
    "isEmailVerified": isEmailVerified,
    "createdAt": createdAt,
    "merchantId": merchantId,
    "isAccountDeleted": isAccountDeleted,
    "isCorporate": isCorporate,
    "links": List<dynamic>.from(links!.map((x) => x)),
    "id": id,
    "state": state,
    "email": email,
    "isPhoneVerified": isPhoneVerified,
    "address": address,
    "pinCreated": pinCreated,
    "dateOfBirth": "${dateOfBirth?.year.toString().padLeft(4, '0')}-${dateOfBirth?.month.toString().padLeft(2, '0')}-${dateOfBirth?.day.toString().padLeft(2, '0')}",
    "isAdmin": isAdmin,
    "isAccountExpired": isAccountExpired,
    "firstName": firstName,
    "isCredentialsExpired": isCredentialsExpired,
    "phoneNumber": phoneNumber,
    "permits": List<dynamic>.from(permits!.map((x) => x)),
    "district": district,
    "middleName": middleName,
    "isAccountLocked": isAccountLocked,
    "referenceCode": referenceCode,
  };
}