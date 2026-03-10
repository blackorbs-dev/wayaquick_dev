// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UploadedKycDocsStatus {
  String? cac;
  String? tin;
  String? utilityBill;
  String? passportPhoto;
  String? driverLicense;
  String? nin;
  String? votersCard;
  String? internationalPassport;
  UploadedKycDocsStatus({
    this.cac,
    this.tin,
    this.utilityBill,
    this.passportPhoto,
    this.driverLicense,
    this.nin,
    this.votersCard,
    this.internationalPassport,
  });


  UploadedKycDocsStatus copyWith({
    String? cac,
    String? tin,
    String? utilityBill,
    String? passportPhoto,
    String? driverLicense,
    String? nin,
    String? votersCard,
    String? internationalPassport,
  }) {
    return UploadedKycDocsStatus(
      cac: cac ?? this.cac,
      tin: tin ?? this.tin,
      utilityBill: utilityBill ?? this.utilityBill,
      passportPhoto: passportPhoto ?? this.passportPhoto,
      driverLicense: driverLicense ?? this.driverLicense,
      nin: nin ?? this.nin,
      votersCard: votersCard ?? this.votersCard,
      internationalPassport: internationalPassport ?? this.internationalPassport,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cac': cac,
      'tin': tin,
      'utilityBill': utilityBill,
      'passportPhoto': passportPhoto,
      'driverLicense': driverLicense,
      'nin': nin,
      'votersCard': votersCard,
      'internationalPassport': internationalPassport,
    };
  }

  factory UploadedKycDocsStatus.fromMap(Map<String, dynamic> map) {   
    return UploadedKycDocsStatus(
      cac: map['data']['userCAC'] != null ? map['data']['userCAC']['adminStatus']  : null,
      tin: map['data']['TIN'] != null ? map['data']['TIN']['adminStatus']  : null,
      utilityBill: map['data']['usersUtilityBill'] != null ? map['data']['usersUtilityBill']['adminStatus']  : null,
      passportPhoto: map['data']['userPassportPhotograph'] != null ? map['data']['userPassportPhotograph']['adminStatus']  : null,
      driverLicense: map['data']['userDriversLicense'] != null ? map['data']['userDriversLicense']['adminStatus']  : null,
      nin: map['data']['userNationalId'] != null ? map['data']['userNationalId']['adminStatus']  : null,
      votersCard: map['data']['userVotersCard'] != null ? map['data']['userVotersCard']['adminStatus'] : null,
      internationalPassport: map['data']['userInternationalPassport'] != null ? map['data']['userInternationalPassport']['adminStatus']  : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UploadedKycDocsStatus.fromJson(String source) => UploadedKycDocsStatus.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UploadedKycDocsStatus(cac: $cac, tin: $tin, utilityBill: $utilityBill, passportPhoto: $passportPhoto, driverLicense: $driverLicense, nin: $nin, votersCard: $votersCard, internationalPassport: $internationalPassport)';
  }

  @override
  bool operator ==(covariant UploadedKycDocsStatus other) {
    if (identical(this, other)) return true;
  
    return 
      other.cac == cac &&
      other.tin == tin &&
      other.utilityBill == utilityBill &&
      other.passportPhoto == passportPhoto &&
      other.driverLicense == driverLicense &&
      other.nin == nin &&
      other.votersCard == votersCard &&
      other.internationalPassport == internationalPassport;
  }

  @override
  int get hashCode {
    return cac.hashCode ^
      tin.hashCode ^
      utilityBill.hashCode ^
      passportPhoto.hashCode ^
      driverLicense.hashCode ^
      nin.hashCode ^
      votersCard.hashCode ^
      internationalPassport.hashCode;
  }
}
