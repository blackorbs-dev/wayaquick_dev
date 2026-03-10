// // ignore_for_file: public_member_api_docs, sort_constructors_first
// import 'dart:convert';

// class KycModel {
//   String? businessName;
//   String? businessDescription;
//   String? businessType;
//   String? businessNationality;
//   String? businessLogo;
//   String? businessEmail;
//   String? businessPhone;
//   String? country;
//   String? state;
//   String? localGovt;
//   String? city;
//   String? streetAddress;
//   String? websiteLink;
//   String? appLink;
//   String? facebookUrl;
//   String? instagramUrl;
//   String? twitterUrl;
//   String? businessAccountProvider;
//   String? businessAccountNumber;
//   String? businessAccountName;
//   String? businessRegistrationType;
//   String? bvn;
//   String? tin;
//   String? businessAddressProve;
//   String? businessAddressProveUrl;
//   String? identificationType;
//   String? identificationUrl;
//   String? approvalStatus;
//   String? reasonForRejection;
//   String? merchantId;
//   String? updatedAt;
//   String? incorporationCertificateUrl;
//   String? memartCertificateUrl;
//   int? businessIndustry;
//   String? businessAddressProveType;
//   String? businessLogoUrl;
//   String? businessNameCertificateUrl;
//   String? businessRegistrationNumber;

//   KycModel({
//     this.businessName = '',
//     this.businessDescription = '',
//     this.businessType= '',
//     this.businessNationality= '',
//     this.businessLogo= '',
//     this.businessEmail= '',
//     this.businessPhone= '',
//     this.country= '',
//     this.state= '',
//     this.localGovt= '',
//     this.city= '',
//     this.streetAddress= '',
//     this.websiteLink= '',
//     this.appLink= '',
//     this.facebookUrl= '',
//     this.instagramUrl= '',
//     this.twitterUrl= '',
//     this.businessAccountProvider= '',
//     this.businessAccountNumber= '',
//     this.businessAccountName= '',
//     this.businessRegistrationType= '',
//     this.bvn= '',
//     this.tin= '',
//     this.businessAddressProve= '',
//     this.businessAddressProveUrl= '',
//     this.identificationType= '',
//     this.identificationUrl= '',
//     this.approvalStatus= '',
//     this.reasonForRejection= '',
//     this.merchantId= '',
//     this.updatedAt= '',
//     this.incorporationCertificateUrl= '',
//     this.memartCertificateUrl= '',
//     this.businessIndustry = 0,
//     this.businessAddressProveType = '',
//     this.businessLogoUrl = '',
//     this.businessNameCertificateUrl = '',
//     this.businessRegistrationNumber = '',

// });

//   Map<String, dynamic> toMap() {
//     final result = <String, dynamic>{};
//     if(businessName != null) {
//       result.addAll({'businessName': businessName});
//     }
//     if(businessDescription !=null) {
//       result.addAll({'businessDescription': businessDescription});
//     }
//     if(businessType != null) {
//       result.addAll({'businessType': businessType});
//     }
//     if(businessNationality != null) {
//       result.addAll({'businessNationality': businessNationality});
//     }
//     if(businessLogo != null){
//       result.addAll({'businessLogoUrl':businessLogo});
//     }
//     if(businessEmail != null){
//       result.addAll({'businessEmail':businessEmail});
//     }
//     if(businessPhone != null){
//       result.addAll({'businessPhoneNumber': businessPhone});
//     }
//     if(country != null){
//       result.addAll({'country': country});
//     }
//     if(state != null){
//       result.addAll({'state': state});
//     }
//     if(localGovt != null){
//       result.addAll({'lga': localGovt});
//     }
//     if(city !=null){
//       result.addAll({'city': city});
//     }
//     if(streetAddress !=null){
//       result.addAll({'streetAddress': streetAddress});
//     }
//     if(websiteLink !=null){
//       result.addAll({'websiteLink': websiteLink});
//     }
//     if(appLink != null){
//       result.addAll({'appLink': appLink});
//     }
//     if(facebookUrl != null){
//       result.addAll({'facebookUrl': facebookUrl});
//     }
//     if(instagramUrl !=null ){
//       result.addAll({'instagramUrl': instagramUrl});
//     }
//     if(twitterUrl != null){
//       result.addAll({'twitterUrl': twitterUrl});
//     }
//     if(businessAccountProvider != null){
//       result.addAll({'businessAccountProvider': businessAccountProvider});
//     }
//     if(businessAccountNumber != null){
//       result.addAll({'businessAccountNumber': businessAccountNumber});
//     }
//     if(businessAccountName != null){
//       result.addAll({'businessAccountName': businessAccountName});
//     }
//     if(businessRegistrationType != null){
//       result.addAll({'businessRegistrationType': businessRegistrationType});
//     }
//     if(bvn !=null){
//       result.addAll({'bvn': bvn});
//     }
//     if(tin != null){
//       result.addAll({'tin':tin});
//     }
//     if(businessAddressProve != null){
//       result.addAll({'businessAddressProveType': businessAddressProve});
//     }
//     if(businessAddressProveUrl != null){
//       result.addAll({'businessAddressProveUrl': businessAddressProveUrl});
//     }
//     if(identificationType != null){
//       result.addAll({'identificationType': identificationType});
//     }
//     if(identificationUrl != null){
//       result.addAll({'identificationUrl': identificationUrl});
//     }
//     if(approvalStatus != null){
//       result.addAll({'approvalStatus': approvalStatus});
//     }
//      if(businessIndustry != null){
//       result.addAll({'businessIndustry': businessIndustry});
//     }
//     if(reasonForRejection != null){
//       result.addAll({'reasonForRejection': reasonForRejection});
//     }
//     if(merchantId != null){
//       result.addAll({'merchantId': merchantId});
//     }
//     if(updatedAt != null){
//       result.addAll({'updatedAt': updatedAt});
//     }
//     if(incorporationCertificateUrl != null){
//       result.addAll({'incorporationCertificateUrl': incorporationCertificateUrl});
//     }
//     if(memartCertificateUrl != null){
//       result.addAll({'memartCertificateUrl': memartCertificateUrl});
//     }

//     return result;

//   }

//   factory KycModel.fromMap(Map<String, dynamic> map) {
//     return KycModel(
//       businessName: map['businessName'],
//       businessDescription: map['businessDescription'],
//       businessType: map['businessType'],
//       businessNationality: map['businessNationality'],
//       businessLogo: map['businessLogoUrl'],
//       businessEmail: map['businessEmail'],
//       businessPhone: map['businessPhoneNumber'],
//       country: map['country'],
//       state: map['state'],
//       localGovt: map['lga'],
//       city: map['city'],
//       streetAddress: map['streetAddress'],
//       websiteLink: map['websiteLink'],
//       appLink: map['appLink'],
//       facebookUrl: map['facebookUrl'],
//       instagramUrl: map['instagramUrl'],
//       twitterUrl: map['twitterUrl'],
//       businessAccountProvider: map['businessAccountProvider'],
//       businessAccountNumber: map['businessAccountNumber'],
//       businessAccountName: map['businessAccountName'],
//       businessRegistrationType: map['businessRegistrationType'],
//       bvn: map['bvn'],
//       tin: map['tin'],
//       businessAddressProve: map['businessAddressProveType'],
//       businessAddressProveUrl: map['businessAddressProveUrl'],
//       identificationType: map['identificationType'],
//       identificationUrl: map['identificationUrl'],
//       approvalStatus: map['approvalStatus'],
//       reasonForRejection: map['reasonForRejection'],
//       merchantId: map['merchantId'],
//       updatedAt: map['updatedAt'],
//       incorporationCertificateUrl: map['incorporationCertificationUrl'],
//       memartCertificateUrl: map['memartCertificateUrl'],

//     );
//   }
//   String toJson() => json.encode(toMap());

//   factory KycModel.fromJson(String source) => KycModel.fromMap(json.decode(source));

//   @override
//   String toString() {
//     return 'KycModel(businessName: $businessName, businessDescription: $businessDescription, businessType: $businessType, businessNationality: $businessNationality, businessLogo: $businessLogo, businessEmail: $businessEmail, businessPhone: $businessPhone, country: $country, state: $state, localGovt: $localGovt, city: $city, streetAddress: $streetAddress, websiteLink: $websiteLink, appLink: $appLink, facebookUrl: $facebookUrl, instagramUrl: $instagramUrl, twitterUrl: $twitterUrl, businessAccountProvider: $businessAccountProvider, businessAccountNumber: $businessAccountNumber, businessAccountName: $businessAccountName, businessRegistrationType: $businessRegistrationType, bvn: $bvn, tin: $tin, businessAddressProve: $businessAddressProve, businessAddressProveUrl: $businessAddressProveUrl, identificationType: $identificationType, identificationUrl: $identificationUrl, approvalStatus: $approvalStatus, reasonForRejection: $reasonForRejection, merchantId: $merchantId, updatedAt: $updatedAt, incorporationCertificateUrl: $incorporationCertificateUrl, memartCertificateUrl: $memartCertificateUrl, businessIndustry: $businessIndustry)';
//   }

//   }

// To parse this JSON data, do
//
//     final kycModel = kycModelFromJson(jsonString);

import 'dart:convert';

class KycModel {
  String? appLink;
  String? businessAccountName;
  String? businessAccountNumber;
  String? businessAccountProvider;
  String? businessAddressProveType;
  String? businessAddressProveUrl;
  String? businessDescription;
  String? businessEmail;
  int? businessIndustry;
  String? customBusinessName;
  String? businessLogoUrl;
  String? businessName;
  String? businessNameCertificateUrl;
  String? businessNationality;
  String? businessPhoneNumber;
  String? businessRegistrationNumber;
  String? businessRegistrationType;
  String? businessType;
  String? bvn;
  dynamic bvnNumber;
  dynamic ninNumber;
  String? cacBnCertificateUrl;
  String? cacItCertificateUrl;
  String? city;
  String? country;
  bool? draft;

  String? directorFirstName;
  String? directorLastName;
  int? directorBvnNumber;
  int? directorNinNumber;

  String? facebookUrl;
  String? identificationType;
  String? identificationUrl;
  String? incorporationCertificateUrl;
  String? instagramUrl;
  String? lga;
  String? memartCertificateUrl;
  String? merchantId;
  String? state;
  String? streetAddress;
  String? tin;
  String? twitterUrl;
  bool? usePaymentLink;
  String? websiteLink;
  String? approvalStatus;

  KycModel({
    this.customBusinessName,
    this.directorFirstName,
    this.directorLastName,
    this.directorBvnNumber,
    this.directorNinNumber,
    this.appLink = '',
    this.businessAccountName = '',
    this.businessAccountNumber = '',
    this.businessAccountProvider = '',
    this.businessAddressProveType = '',
    this.businessAddressProveUrl = '',
    this.businessDescription = '',
    this.businessEmail = '',
    this.businessIndustry = 0,
    this.bvnNumber,
    this.ninNumber,
    this.businessLogoUrl = '',
    this.businessName = '',
    this.businessNameCertificateUrl = '',
    this.businessNationality = '',
    this.businessPhoneNumber = '',
    this.businessRegistrationNumber = '',
    this.businessRegistrationType = '',
    this.businessType = '',
    this.bvn = '',
    this.cacBnCertificateUrl = '',
    this.cacItCertificateUrl = '',
    this.city = '',
    this.country = '',
    this.draft = true,
    this.facebookUrl = '',
    this.identificationType = '',
    this.identificationUrl = '',
    this.incorporationCertificateUrl = '',
    this.instagramUrl = '',
    this.lga = '',
    this.memartCertificateUrl = '',
    this.merchantId = '',
    this.state = '',
    this.streetAddress = '',
    this.tin = '',
    this.twitterUrl = '',
    this.usePaymentLink = true,
    this.websiteLink = '',
    this.approvalStatus,
  });

  KycModel copyWith({
    String? appLink,
    String? businessAccountName,
    String? businessAccountNumber,
    String? businessAccountProvider,
    String? businessAddressProveType,
    String? businessAddressProveUrl,
    String? businessDescription,
    String? businessEmail,
    int? businessIndustry,
    String? businessLogoUrl,
    String? businessName,
    String? businessNameCertificateUrl,
    String? businessNationality,
    String? businessPhoneNumber,
    String? businessRegistrationNumber,
    String? businessRegistrationType,
    String? businessType,
    String? bvn,
    String? cacBnCertificateUrl,
    String? cacItCertificateUrl,
    String? city,
    String? country,
    bool? draft,
    String? facebookUrl,
    String? identificationType,
    String? identificationUrl,
    String? incorporationCertificateUrl,
    String? instagramUrl,
    String? lga,
    String? memartCertificateUrl,
    String? merchantId,
    String? state,
    String? streetAddress,
    String? tin,
    String? twitterUrl,
    bool? usePaymentLink,
    String? websiteLink,
    String? approvalStatus,
  }) =>
      KycModel(
        approvalStatus: approvalStatus ?? this.approvalStatus,
        appLink: appLink ?? this.appLink,
        businessAccountName: businessAccountName ?? this.businessAccountName,
        businessAccountNumber: businessAccountNumber ?? this.businessAccountNumber,
        businessAccountProvider: businessAccountProvider ?? this.businessAccountProvider,
        businessAddressProveType: businessAddressProveType ?? this.businessAddressProveType,
        businessAddressProveUrl: businessAddressProveUrl ?? this.businessAddressProveUrl,
        businessDescription: businessDescription ?? this.businessDescription,
        businessEmail: businessEmail ?? this.businessEmail,
        businessIndustry: businessIndustry ?? this.businessIndustry,
        businessLogoUrl: businessLogoUrl ?? this.businessLogoUrl,
        businessName: businessName ?? this.businessName,
        businessNameCertificateUrl: businessNameCertificateUrl ?? this.businessNameCertificateUrl,
        businessNationality: businessNationality ?? this.businessNationality,
        businessPhoneNumber: businessPhoneNumber ?? this.businessPhoneNumber,
        businessRegistrationNumber: businessRegistrationNumber ?? this.businessRegistrationNumber,
        businessRegistrationType: businessRegistrationType ?? this.businessRegistrationType,
        businessType: businessType ?? this.businessType,
        bvn: bvn ?? this.bvn,
        cacBnCertificateUrl: cacBnCertificateUrl ?? this.cacBnCertificateUrl,
        cacItCertificateUrl: cacItCertificateUrl ?? this.cacItCertificateUrl,
        city: city ?? this.city,
        country: country ?? this.country,
        draft: draft ?? this.draft,
        facebookUrl: facebookUrl ?? this.facebookUrl,
        identificationType: identificationType ?? this.identificationType,
        identificationUrl: identificationUrl ?? this.identificationUrl,
        incorporationCertificateUrl: incorporationCertificateUrl ?? this.incorporationCertificateUrl,
        instagramUrl: instagramUrl ?? this.instagramUrl,
        lga: lga ?? this.lga,
        memartCertificateUrl: memartCertificateUrl ?? this.memartCertificateUrl,
        merchantId: merchantId ?? this.merchantId,
        state: state ?? this.state,
        streetAddress: streetAddress ?? this.streetAddress,
        tin: tin ?? this.tin,
        twitterUrl: twitterUrl ?? this.twitterUrl,
        usePaymentLink: usePaymentLink ?? this.usePaymentLink,
        websiteLink: websiteLink ?? this.websiteLink,
      );

  factory KycModel.fromRawJson(String str) => KycModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLink': appLink,
      'businessAccountName': businessAccountName,
      'businessAccountNumber': businessAccountNumber,
      'businessAccountProvider': businessAccountProvider,
      'businessAddressProveType': businessAddressProveType,
      'businessAddressProveUrl': businessAddressProveUrl,
      'businessDescription': businessDescription,
      'businessEmail': businessEmail,
      "directorNinNumber": directorNinNumber,
      "directorFirstName": directorFirstName,
      "directorLastName": directorLastName,
      "directorBvnNumber": directorBvnNumber,
      'businessIndustry': businessIndustry,
      'businessLogoUrl': businessLogoUrl,
      'businessName': businessName,
      'businessNameCertificateUrl': businessNameCertificateUrl,
      'businessNationality': businessNationality,
      'businessPhoneNumber': businessPhoneNumber,
      'businessRegistrationNumber': businessRegistrationNumber,
      'businessRegistrationType': businessRegistrationType,
      'businessType': businessType,
      'bvn': bvn,
      'bvnNumber': bvnNumber,
      'ninNumber': ninNumber,
      'cacBnCertificateUrl': cacBnCertificateUrl,
      'cacItCertificateUrl': cacItCertificateUrl,
      'city': city,
      'country': country,
      'draft': draft,
      'facebookUrl': facebookUrl,
      'identificationType': identificationType,
      'identificationUrl': identificationUrl,
      'incorporationCertificateUrl': incorporationCertificateUrl,
      'instagramUrl': instagramUrl,
      'lga': lga,
      'memartCertificateUrl': memartCertificateUrl,
      'merchantId': merchantId,
      'state': state,
      'streetAddress': streetAddress,
      'tin': tin,
      'twitterUrl': twitterUrl,
      'usePaymentLink': usePaymentLink,
      'websiteLink': websiteLink,
    };
  }

  factory KycModel.fromJson(Map<String, dynamic> json) {
    print(json["approvalStatus"]);
    return KycModel(
      appLink: json["appLink"],
      businessAccountName: json["businessAccountName"],
      businessAccountNumber: json["businessAccountNumber"],
      businessAccountProvider: json["businessAccountProvider"],
      businessAddressProveType: json["businessAddressProveType"],
      businessAddressProveUrl: json["businessAddressProveUrl"],
      businessDescription: json["businessDescription"],
      directorFirstName: json["directorFirstName"],
      directorLastName: json["directorLastName"],
      directorBvnNumber: json["directorBvnNumber"],
      directorNinNumber: json['directorNinNumber'],
      businessEmail: json["businessEmail"],
      businessIndustry: json["businessIndustry"]['id'],
      customBusinessName: json["businessIndustry"]['name'],
      businessLogoUrl: json["businessLogoUrl"],
      businessName: json["businessName"],
      businessNameCertificateUrl: json["businessNameCertificateUrl"],
      businessNationality: json["businessNationality"],
      businessPhoneNumber: json["businessPhoneNumber"],
      businessRegistrationNumber: json["businessRegistrationNumber"],
      businessRegistrationType: json["businessRegistrationType"],
      businessType: json["businessType"],
      bvn: json["bvn"],
      cacBnCertificateUrl: json["cacBnCertificateUrl"],
      cacItCertificateUrl: json["cacItCertificateUrl"],
      city: json["city"],
      country: json["country"],
      draft: json["draft"],
      ninNumber: json["ninNumber"],
      bvnNumber: json["bvnNumber"],
      facebookUrl: json["facebookUrl"],
      identificationType: json["identificationType"],
      identificationUrl: json["identificationUrl"],
      incorporationCertificateUrl: json["incorporationCertificateUrl"],
      instagramUrl: json["instagramUrl"],
      lga: json["lga"],
      memartCertificateUrl: json["memartCertificateUrl"],
      merchantId: json["merchantId"],
      state: json["state"],
      streetAddress: json["streetAddress"],
      tin: json["tin"],
      twitterUrl: json["twitterUrl"],
      usePaymentLink: json["usePaymentLink"],
      websiteLink: json["websiteLink"],
      approvalStatus: json["approvalStatus"],
    );
  }

  Map<String, dynamic> toJson() => {
        "appLink": appLink,
        "businessAccountName": businessAccountName,
        "businessAccountNumber": businessAccountNumber,
        "businessAccountProvider": businessAccountProvider,
        "businessAddressProveType": businessAddressProveType,
        "businessAddressProveUrl": businessAddressProveUrl,
        "businessDescription": businessDescription,
        "businessEmail": businessEmail,
        "directorFirstName": directorFirstName,
        "directorLastName": directorLastName,
        "directorBvnNumber": directorBvnNumber,
        "directorNinNumber": directorNinNumber,
        "businessIndustry": businessIndustry,
        "businessLogoUrl": businessLogoUrl,
        "businessName": businessName,
        "businessNameCertificateUrl": businessNameCertificateUrl,
        "businessNationality": businessNationality,
        "businessPhoneNumber": businessPhoneNumber,
        "businessRegistrationNumber": businessRegistrationNumber,
        "businessRegistrationType": businessRegistrationType,
        "businessType": businessType,
        'bvnNumber': bvnNumber,
        'ninNumber': ninNumber,
        "bvn": bvn,
        "cacBnCertificateUrl": cacBnCertificateUrl,
        "cacItCertificateUrl": cacItCertificateUrl,
        "city": city,
        "country": country,
        "draft": draft,
        "facebookUrl": facebookUrl,
        "identificationType": identificationType,
        "identificationUrl": identificationUrl,
        "incorporationCertificateUrl": incorporationCertificateUrl,
        "instagramUrl": instagramUrl,
        "lga": lga,
        "memartCertificateUrl": memartCertificateUrl,
        "merchantId": merchantId,
        "state": state,
        "streetAddress": streetAddress,
        "tin": tin,
        "twitterUrl": twitterUrl,
        "usePaymentLink": usePaymentLink,
        "websiteLink": websiteLink,
      };

  @override
  String toString() {
    return 'KycModel(appLink: $appLink, businessAccountName: $businessAccountName, businessAccountNumber: $businessAccountNumber, businessAccountProvider: $businessAccountProvider, businessAddressProveType: $businessAddressProveType, businessAddressProveUrl: $businessAddressProveUrl, businessDescription: $businessDescription, businessEmail: $businessEmail, businessIndustry: $businessIndustry, businessLogoUrl: $businessLogoUrl, businessName: $businessName, businessNameCertificateUrl: $businessNameCertificateUrl, businessNationality: $businessNationality, businessPhoneNumber: $businessPhoneNumber, businessRegistrationNumber: $businessRegistrationNumber, businessRegistrationType: $businessRegistrationType, businessType: $businessType, bvn: $bvn, cacBnCertificateUrl: $cacBnCertificateUrl, cacItCertificateUrl: $cacItCertificateUrl, city: $city, country: $country, draft: $draft, facebookUrl: $facebookUrl, identificationType: $identificationType, identificationUrl: $identificationUrl, incorporationCertificateUrl: $incorporationCertificateUrl, instagramUrl: $instagramUrl, lga: $lga, memartCertificateUrl: $memartCertificateUrl, merchantId: $merchantId, state: $state, streetAddress: $streetAddress, tin: $tin, twitterUrl: $twitterUrl, usePaymentLink: $usePaymentLink, websiteLink: $websiteLink, approvalStatus: $approvalStatus)';
  }
}
