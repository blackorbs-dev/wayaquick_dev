
class KycBusinessModel {
  KycBusinessModel({
      String? merchantId, 
      dynamic userId, 
      String? businessName, 
      String? businessDescription, 
      BusinessIndustry? businessIndustry, 
      String? businessType, 
      String? businessNationality, 
      String? businessLogoUrl, 
      String? businessEmail, 
      String? businessPhoneNumber, 
      String? country, 
      String? state, 
      String? lga, 
      String? city, 
      String? streetAddress, 
      bool? usePaymentLink, 
      String? websiteLink, 
      String? appLink, 
      String? facebookUrl, 
      String? instagramUrl, 
      String? twitterUrl, 
      String? businessAccountProvider, 
      String? businessAccountNumber, 
      String? businessAccountName, 
      String? businessRegistrationType, 
      String? memartCertificateUrl, 
      dynamic cacItCertificateUrl, 
      dynamic cacBnCertificateUrl, 
      String? incorporationCertificateUrl, 
      dynamic businessNameCertificateUrl, 
      String? businessRegistrationNumber, 
      String? tin, 
      String? bvn, 
      String? businessAddressProveType, 
      String? businessAddressProveUrl, 
      String? identificationType, 
      String? identificationUrl, 
      String? approvalStatus, 
      num? statusModifiedBy, 
      String? statusLastModifiedOn, 
      String? reasonForRejection, 
      String? createdAt, 
      String? updatedAt, 
      bool? deleted, 
      dynamic deletedBy, 
      dynamic dateDeleted,}){
    _merchantId = merchantId;
    _userId = userId;
    _businessName = businessName;
    _businessDescription = businessDescription;
    _businessIndustry = businessIndustry;
    _businessType = businessType;
    _businessNationality = businessNationality;
    _businessLogoUrl = businessLogoUrl;
    _businessEmail = businessEmail;
    _businessPhoneNumber = businessPhoneNumber;
    _country = country;
    _state = state;
    _lga = lga;
    _city = city;
    _streetAddress = streetAddress;
    _usePaymentLink = usePaymentLink;
    _websiteLink = websiteLink;
    _appLink = appLink;
    _facebookUrl = facebookUrl;
    _instagramUrl = instagramUrl;
    _twitterUrl = twitterUrl;
    _businessAccountProvider = businessAccountProvider;
    _businessAccountNumber = businessAccountNumber;
    _businessAccountName = businessAccountName;
    _businessRegistrationType = businessRegistrationType;
    _memartCertificateUrl = memartCertificateUrl;
    _cacItCertificateUrl = cacItCertificateUrl;
    _cacBnCertificateUrl = cacBnCertificateUrl;
    _incorporationCertificateUrl = incorporationCertificateUrl;
    _businessNameCertificateUrl = businessNameCertificateUrl;
    _businessRegistrationNumber = businessRegistrationNumber;
    _tin = tin;
    _bvn = bvn;
    _businessAddressProveType = businessAddressProveType;
    _businessAddressProveUrl = businessAddressProveUrl;
    _identificationType = identificationType;
    _identificationUrl = identificationUrl;
    _approvalStatus = approvalStatus;
    _statusModifiedBy = statusModifiedBy;
    _statusLastModifiedOn = statusLastModifiedOn;
    _reasonForRejection = reasonForRejection;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deleted = deleted;
    _deletedBy = deletedBy;
    _dateDeleted = dateDeleted;
}

  KycBusinessModel.fromJson(dynamic json) {
    _merchantId = json['merchantId'];
    _userId = json['userId'];
    _businessName = json['businessName'];
    _businessDescription = json['businessDescription'];
    _businessIndustry = json['businessIndustry'] != null ? BusinessIndustry.fromJson(json['businessIndustry']) : null;
    _businessType = json['businessType'];
    _businessNationality = json['businessNationality'];
    _businessLogoUrl = json['businessLogoUrl'];
    _businessEmail = json['businessEmail'];
    _businessPhoneNumber = json['businessPhoneNumber'];
    _country = json['country'];
    _state = json['state'];
    _lga = json['lga'];
    _city = json['city'];
    _streetAddress = json['streetAddress'];
    _usePaymentLink = json['usePaymentLink'];
    _websiteLink = json['websiteLink'];
    _appLink = json['appLink'];
    _facebookUrl = json['facebookUrl'];
    _instagramUrl = json['instagramUrl'];
    _twitterUrl = json['twitterUrl'];
    _businessAccountProvider = json['businessAccountProvider'];
    _businessAccountNumber = json['businessAccountNumber'];
    _businessAccountName = json['businessAccountName'];
    _businessRegistrationType = json['businessRegistrationType'];
    _memartCertificateUrl = json['memartCertificateUrl'];
    _cacItCertificateUrl = json['cacItCertificateUrl'];
    _cacBnCertificateUrl = json['cacBnCertificateUrl'];
    _incorporationCertificateUrl = json['incorporationCertificateUrl'];
    _businessNameCertificateUrl = json['businessNameCertificateUrl'];
    _businessRegistrationNumber = json['businessRegistrationNumber'];
    _tin = json['tin'];
    _bvn = json['bvn'];
    _businessAddressProveType = json['businessAddressProveType'];
    _businessAddressProveUrl = json['businessAddressProveUrl'];
    _identificationType = json['identificationType'];
    _identificationUrl = json['identificationUrl'];
    _approvalStatus = json['approvalStatus'];
    _statusModifiedBy = json['statusModifiedBy'];
    _statusLastModifiedOn = json['statusLastModifiedOn'];
    _reasonForRejection = json['reasonForRejection'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _deleted = json['deleted'];
    _deletedBy = json['deletedBy'];
    _dateDeleted = json['dateDeleted'];
  }
  String? _merchantId;
  dynamic _userId;
  String? _businessName;
  String? _businessDescription;
  BusinessIndustry? _businessIndustry;
  String? _businessType;
  String? _businessNationality;
  String? _businessLogoUrl;
  String? _businessEmail;
  String? _businessPhoneNumber;
  String? _country;
  String? _state;
  String? _lga;
  String? _city;
  String? _streetAddress;
  bool? _usePaymentLink;
  String? _websiteLink;
  String? _appLink;
  String? _facebookUrl;
  String? _instagramUrl;
  String? _twitterUrl;
  String? _businessAccountProvider;
  String? _businessAccountNumber;
  String? _businessAccountName;
  String? _businessRegistrationType;
  String? _memartCertificateUrl;
  dynamic _cacItCertificateUrl;
  dynamic _cacBnCertificateUrl;
  String? _incorporationCertificateUrl;
  dynamic _businessNameCertificateUrl;
  String? _businessRegistrationNumber;
  String? _tin;
  String? _bvn;
  String? _businessAddressProveType;
  String? _businessAddressProveUrl;
  String? _identificationType;
  String? _identificationUrl;
  String? _approvalStatus;
  num? _statusModifiedBy;
  String? _statusLastModifiedOn;
  String? _reasonForRejection;
  String? _createdAt;
  String? _updatedAt;
  bool? _deleted;
  dynamic _deletedBy;
  dynamic _dateDeleted;
KycBusinessModel copyWith({  String? merchantId,
  dynamic userId,
  String? businessName,
  String? businessDescription,
  BusinessIndustry? businessIndustry,
  String? businessType,
  String? businessNationality,
  String? businessLogoUrl,
  String? businessEmail,
  String? businessPhoneNumber,
  String? country,
  String? state,
  String? lga,
  String? city,
  String? streetAddress,
  bool? usePaymentLink,
  String? websiteLink,
  String? appLink,
  String? facebookUrl,
  String? instagramUrl,
  String? twitterUrl,
  String? businessAccountProvider,
  String? businessAccountNumber,
  String? businessAccountName,
  String? businessRegistrationType,
  String? memartCertificateUrl,
  dynamic cacItCertificateUrl,
  dynamic cacBnCertificateUrl,
  String? incorporationCertificateUrl,
  dynamic businessNameCertificateUrl,
  String? businessRegistrationNumber,
  String? tin,
  String? bvn,
  String? businessAddressProveType,
  String? businessAddressProveUrl,
  String? identificationType,
  String? identificationUrl,
  String? approvalStatus,
  num? statusModifiedBy,
  String? statusLastModifiedOn,
  String? reasonForRejection,
  String? createdAt,
  String? updatedAt,
  bool? deleted,
  dynamic deletedBy,
  dynamic dateDeleted,
}) => KycBusinessModel(  merchantId: merchantId ?? _merchantId,
  userId: userId ?? _userId,
  businessName: businessName ?? _businessName,
  businessDescription: businessDescription ?? _businessDescription,
  businessIndustry: businessIndustry ?? _businessIndustry,
  businessType: businessType ?? _businessType,
  businessNationality: businessNationality ?? _businessNationality,
  businessLogoUrl: businessLogoUrl ?? _businessLogoUrl,
  businessEmail: businessEmail ?? _businessEmail,
  businessPhoneNumber: businessPhoneNumber ?? _businessPhoneNumber,
  country: country ?? _country,
  state: state ?? _state,
  lga: lga ?? _lga,
  city: city ?? _city,
  streetAddress: streetAddress ?? _streetAddress,
  usePaymentLink: usePaymentLink ?? _usePaymentLink,
  websiteLink: websiteLink ?? _websiteLink,
  appLink: appLink ?? _appLink,
  facebookUrl: facebookUrl ?? _facebookUrl,
  instagramUrl: instagramUrl ?? _instagramUrl,
  twitterUrl: twitterUrl ?? _twitterUrl,
  businessAccountProvider: businessAccountProvider ?? _businessAccountProvider,
  businessAccountNumber: businessAccountNumber ?? _businessAccountNumber,
  businessAccountName: businessAccountName ?? _businessAccountName,
  businessRegistrationType: businessRegistrationType ?? _businessRegistrationType,
  memartCertificateUrl: memartCertificateUrl ?? _memartCertificateUrl,
  cacItCertificateUrl: cacItCertificateUrl ?? _cacItCertificateUrl,
  cacBnCertificateUrl: cacBnCertificateUrl ?? _cacBnCertificateUrl,
  incorporationCertificateUrl: incorporationCertificateUrl ?? _incorporationCertificateUrl,
  businessNameCertificateUrl: businessNameCertificateUrl ?? _businessNameCertificateUrl,
  businessRegistrationNumber: businessRegistrationNumber ?? _businessRegistrationNumber,
  tin: tin ?? _tin,
  bvn: bvn ?? _bvn,
  businessAddressProveType: businessAddressProveType ?? _businessAddressProveType,
  businessAddressProveUrl: businessAddressProveUrl ?? _businessAddressProveUrl,
  identificationType: identificationType ?? _identificationType,
  identificationUrl: identificationUrl ?? _identificationUrl,
  approvalStatus: approvalStatus ?? _approvalStatus,
  statusModifiedBy: statusModifiedBy ?? _statusModifiedBy,
  statusLastModifiedOn: statusLastModifiedOn ?? _statusLastModifiedOn,
  reasonForRejection: reasonForRejection ?? _reasonForRejection,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deleted: deleted ?? _deleted,
  deletedBy: deletedBy ?? _deletedBy,
  dateDeleted: dateDeleted ?? _dateDeleted,
);
  String? get merchantId => _merchantId;
  dynamic get userId => _userId;
  String? get businessName => _businessName;
  String? get businessDescription => _businessDescription;
  BusinessIndustry? get businessIndustry => _businessIndustry;
  String? get businessType => _businessType;
  String? get businessNationality => _businessNationality;
  String? get businessLogoUrl => _businessLogoUrl;
  String? get businessEmail => _businessEmail;
  String? get businessPhoneNumber => _businessPhoneNumber;
  String? get country => _country;
  String? get state => _state;
  String? get lga => _lga;
  String? get city => _city;
  String? get streetAddress => _streetAddress;
  bool? get usePaymentLink => _usePaymentLink;
  String? get websiteLink => _websiteLink;
  String? get appLink => _appLink;
  String? get facebookUrl => _facebookUrl;
  String? get instagramUrl => _instagramUrl;
  String? get twitterUrl => _twitterUrl;
  String? get businessAccountProvider => _businessAccountProvider;
  String? get businessAccountNumber => _businessAccountNumber;
  String? get businessAccountName => _businessAccountName;
  String? get businessRegistrationType => _businessRegistrationType;
  String? get memartCertificateUrl => _memartCertificateUrl;
  dynamic get cacItCertificateUrl => _cacItCertificateUrl;
  dynamic get cacBnCertificateUrl => _cacBnCertificateUrl;
  String? get incorporationCertificateUrl => _incorporationCertificateUrl;
  dynamic get businessNameCertificateUrl => _businessNameCertificateUrl;
  String? get businessRegistrationNumber => _businessRegistrationNumber;
  String? get tin => _tin;
  String? get bvn => _bvn;
  String? get businessAddressProveType => _businessAddressProveType;
  String? get businessAddressProveUrl => _businessAddressProveUrl;
  String? get identificationType => _identificationType;
  String? get identificationUrl => _identificationUrl;
  String? get approvalStatus => _approvalStatus;
  num? get statusModifiedBy => _statusModifiedBy;
  String? get statusLastModifiedOn => _statusLastModifiedOn;
  String? get reasonForRejection => _reasonForRejection;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get deleted => _deleted;
  dynamic get deletedBy => _deletedBy;
  dynamic get dateDeleted => _dateDeleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['merchantId'] = _merchantId;
    map['userId'] = _userId;
    map['businessName'] = _businessName;
    map['businessDescription'] = _businessDescription;
    if (_businessIndustry != null) {
      map['businessIndustry'] = _businessIndustry?.toJson();
    }
    map['businessType'] = _businessType;
    map['businessNationality'] = _businessNationality;
    map['businessLogoUrl'] = _businessLogoUrl;
    map['businessEmail'] = _businessEmail;
    map['businessPhoneNumber'] = _businessPhoneNumber;
    map['country'] = _country;
    map['state'] = _state;
    map['lga'] = _lga;
    map['city'] = _city;
    map['streetAddress'] = _streetAddress;
    map['usePaymentLink'] = _usePaymentLink;
    map['websiteLink'] = _websiteLink;
    map['appLink'] = _appLink;
    map['facebookUrl'] = _facebookUrl;
    map['instagramUrl'] = _instagramUrl;
    map['twitterUrl'] = _twitterUrl;
    map['businessAccountProvider'] = _businessAccountProvider;
    map['businessAccountNumber'] = _businessAccountNumber;
    map['businessAccountName'] = _businessAccountName;
    map['businessRegistrationType'] = _businessRegistrationType;
    map['memartCertificateUrl'] = _memartCertificateUrl;
    map['cacItCertificateUrl'] = _cacItCertificateUrl;
    map['cacBnCertificateUrl'] = _cacBnCertificateUrl;
    map['incorporationCertificateUrl'] = _incorporationCertificateUrl;
    map['businessNameCertificateUrl'] = _businessNameCertificateUrl;
    map['businessRegistrationNumber'] = _businessRegistrationNumber;
    map['tin'] = _tin;
    map['bvn'] = _bvn;
    map['businessAddressProveType'] = _businessAddressProveType;
    map['businessAddressProveUrl'] = _businessAddressProveUrl;
    map['identificationType'] = _identificationType;
    map['identificationUrl'] = _identificationUrl;
    map['approvalStatus'] = _approvalStatus;
    map['statusModifiedBy'] = _statusModifiedBy;
    map['statusLastModifiedOn'] = _statusLastModifiedOn;
    map['reasonForRejection'] = _reasonForRejection;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['deleted'] = _deleted;
    map['deletedBy'] = _deletedBy;
    map['dateDeleted'] = _dateDeleted;
    return map;
  }

  static List<KycBusinessModel> listFromJson(List? list) {  if (list == null) return [];  if (list.isEmpty) return [];  return list.map((item) => KycBusinessModel.fromJson(item)).toList();}


}

/// id : 1
/// name : "Software Techie"
/// createdBy : 41
/// createdAt : "2022-07-14T09:36:59.532+00:00"
/// updatedAt : "2022-08-02T06:43:31.770+00:00"
/// deleted : true
/// deletedBy : 463
/// dateDeleted : "2022-08-02T06:43:41.637+00:00"

class BusinessIndustry {
  BusinessIndustry({
      num? id, 
      String? name, 
      num? createdBy, 
      String? createdAt, 
      String? updatedAt, 
      bool? deleted, 
      num? deletedBy, 
      String? dateDeleted,}){
    _id = id;
    _name = name;
    _createdBy = createdBy;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _deleted = deleted;
    _deletedBy = deletedBy;
    _dateDeleted = dateDeleted;
}

  BusinessIndustry.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _createdBy = json['createdBy'];
    _createdAt = json['createdAt'];
    _updatedAt = json['updatedAt'];
    _deleted = json['deleted'];
    _deletedBy = json['deletedBy'];
    _dateDeleted = json['dateDeleted'];
  }
  num? _id;
  String? _name;
  num? _createdBy;
  String? _createdAt;
  String? _updatedAt;
  bool? _deleted;
  num? _deletedBy;
  String? _dateDeleted;
BusinessIndustry copyWith({  num? id,
  String? name,
  num? createdBy,
  String? createdAt,
  String? updatedAt,
  bool? deleted,
  num? deletedBy,
  String? dateDeleted,
}) => BusinessIndustry(  id: id ?? _id,
  name: name ?? _name,
  createdBy: createdBy ?? _createdBy,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  deleted: deleted ?? _deleted,
  deletedBy: deletedBy ?? _deletedBy,
  dateDeleted: dateDeleted ?? _dateDeleted,
);
  num? get id => _id;
  String? get name => _name;
  num? get createdBy => _createdBy;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get deleted => _deleted;
  num? get deletedBy => _deletedBy;
  String? get dateDeleted => _dateDeleted;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['createdBy'] = _createdBy;
    map['createdAt'] = _createdAt;
    map['updatedAt'] = _updatedAt;
    map['deleted'] = _deleted;
    map['deletedBy'] = _deletedBy;
    map['dateDeleted'] = _dateDeleted;
    return map;
  }

  static List<KycBusinessModel> listFromJson(List? list) {  if (list == null) return [];  if (list.isEmpty) return [];  return list.map((item) => KycBusinessModel.fromJson(item)).toList();}

}