class AuthBvnCheckModel {
  final bool? status;
  final int? code;
  final String? message;
  final AuthBvnCheckData? data;

  AuthBvnCheckModel({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  factory AuthBvnCheckModel.fromJson(Map<String, dynamic> json) {
    return AuthBvnCheckModel(
      status: json['status'] as bool?,
      code: json['code'] as int?,
      message: json['message'] as String?,
      data: json['data'] != null ? AuthBvnCheckData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'code': code,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class AuthBvnCheckData {
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? dateOfBirth;
  final String? gender;
  final String? email;
  final String? title;
  final String? maritalStatus;
  final String? watchListed;
  final String? levelOfAccount;
  final String? bvn;
  final String? phoneNumber1;
  final String? phoneNumber2;
  final dynamic registrationDate;
  final String? enrollmentBank;
  final String? enrollmentBranch;
  final String? lgaOfOrigin;
  final String? lgaOfResidence;
  final String? nameOnCard;
  final String? nationality;
  final String? residentialAddress;
  final String? stateOfOrigin;
  final String? stateOfResidence;
  final String? base64Image;

  AuthBvnCheckData({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.dateOfBirth,
    required this.gender,
    required this.title,
    required this.maritalStatus,
    required this.watchListed,
    required this.levelOfAccount,
    this.email,
    required this.bvn,
    required this.phoneNumber1,
    required this.phoneNumber2,
    required this.registrationDate,
    required this.enrollmentBank,
    required this.enrollmentBranch,
    required this.lgaOfOrigin,
    required this.lgaOfResidence,
    required this.nameOnCard,
    required this.nationality,
    required this.residentialAddress,
    required this.stateOfOrigin,
    required this.stateOfResidence,
    required this.base64Image,
  });

  factory AuthBvnCheckData.fromJson(Map<String, dynamic> json) {
    return AuthBvnCheckData(
      firstName: json['firstName'],
      middleName: json['middleName'],
      lastName: json['lastName'],
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
      title: json['title'],
      maritalStatus: json['maritalStatus'],
      watchListed: json['watchListed'],
      levelOfAccount: json['levelOfAccount'],
      email: json['email'],
      bvn: json['bvn'],
      phoneNumber1: json['phoneNumber1'],
      phoneNumber2: json['phoneNumber2'],
      registrationDate: json['registrationDate'],
      enrollmentBank: json['enrollmentBank'],
      enrollmentBranch: json['enrollmentBranch'],
      lgaOfOrigin: json['lgaOfOrigin'],
      lgaOfResidence: json['lgaOfResidence'],
      nameOnCard: json['nameOnCard'],
      nationality: json['nationality'],
      residentialAddress: json['residentialAddress'],
      stateOfOrigin: json['stateOfOrigin'],
      stateOfResidence: json['stateOfResidence'],
      base64Image: json['base64Image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'middleName': middleName,
      'lastName': lastName,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'title': title,
      'maritalStatus': maritalStatus,
      'watchListed': watchListed,
      'levelOfAccount': levelOfAccount,
      'email': email,
      'bvn': bvn,
      'phoneNumber1': phoneNumber1,
      'phoneNumber2': phoneNumber2,
      'registrationDate': registrationDate,
      'enrollmentBank': enrollmentBank,
      'enrollmentBranch': enrollmentBranch,
      'lgaOfOrigin': lgaOfOrigin,
      'lgaOfResidence': lgaOfResidence,
      'nameOnCard': nameOnCard,
      'nationality': nationality,
      'residentialAddress': residentialAddress,
      'stateOfOrigin': stateOfOrigin,
      'stateOfResidence': stateOfResidence,
      'base64Image': base64Image,
    };
  }
}
