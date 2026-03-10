class KycRequestDto {
  String? merchantId;
  int? userBvnNumber;
  int? userNinNumber;
  String? directorFirstName;
  String? directorLastName;
  int? directorNinNumber;
  int? directorBvnNumber;
  String? businessName;
  String? businessDescription;
  int? businessIndustry;
  String? businessType;
  String? businessNationality;
  String? businessLogoUrl;
  String? businessEmail;
  String? businessPhoneNumber;
  String? country;
  String? state;
  String? lga;
  String? city;
  String? streetAddress;
  bool? usePaymentLink;
  String? websiteLink;
  String? appLink;
  String? facebookUrl;
  String? instagramUrl;
  String? twitterUrl;
  String? businessAccountProvider;
  String? businessAccountNumber;
  String? businessAccountName;
  String? businessRegistrationType;
  String? directorPhotoUrl;
  String? directorNinImageUrl;
  String? memartCertificateUrl;
  String? cacItCertificateUrl;
  String? cacBnCertificateUrl;
  String? incorporationCertificateUrl;
  String? businessNameCertificateUrl;
  String? businessRegistrationNumber;
  String? tin;
  String? businessAddressProveType;
  String? businessAddressProveUrl;
  String? identificationType;
  String? identificationUrl;
  bool? draft;
   String? firstName;
  String? lastName;

  KycRequestDto({
    this.merchantId,
    this.userBvnNumber,
    this.userNinNumber,
    this.directorFirstName,
    this.directorLastName,
    this.directorNinNumber,
    this.directorBvnNumber,
    this.businessName,
    this.businessDescription,
    this.businessIndustry,
    this.businessType,
    this.businessNationality,
    this.businessLogoUrl,
    this.businessEmail,
    this.businessPhoneNumber,
    this.country,
    this.state,
    this.lga,
    this.city,
    this.streetAddress,
    this.usePaymentLink,
    this.websiteLink,
    this.appLink,
    this.facebookUrl,
    this.instagramUrl,
    this.twitterUrl,
    this.businessAccountProvider,
    this.businessAccountNumber,
    this.businessAccountName,
    this.businessRegistrationType,
    this.directorPhotoUrl,
    this.directorNinImageUrl,
    this.memartCertificateUrl,
    this.cacItCertificateUrl,
    this.cacBnCertificateUrl,
    this.incorporationCertificateUrl,
    this.businessNameCertificateUrl,
    this.businessRegistrationNumber,
    this.tin,
    this.businessAddressProveType,
    this.businessAddressProveUrl,
    this.identificationType,
    this.identificationUrl,
    this.draft,
    this.firstName,
    this.lastName,
  });

  factory KycRequestDto.fromJson(Map<String, dynamic> json) {
    return KycRequestDto()
      ..merchantId = json['merchantId']
      ..userBvnNumber = json['userBvnNumber']
      ..userNinNumber = json['userNinNumber']
      ..directorFirstName = json['directorFirstName']
      ..directorLastName = json['directorLastName']
      ..directorNinNumber = json['directorNinNumber']
      ..directorBvnNumber = json['directorBvnNumber']
      ..businessName = json['businessName']
      ..businessDescription = json['businessDescription']
      ..businessIndustry = json['businessIndustry']
      ..businessType = json['businessType']
      ..businessNationality = json['businessNationality']
      ..businessLogoUrl = json['businessLogoUrl']
      ..businessEmail = json['businessEmail']
      ..businessPhoneNumber = json['businessPhoneNumber']
      ..country = json['country']
      ..state = json['state']
      ..lga = json['lga']
      ..city = json['city']
      ..streetAddress = json['streetAddress']
      ..usePaymentLink = json['usePaymentLink']
      ..websiteLink = json['websiteLink']
      ..appLink = json['appLink']
      ..facebookUrl = json['facebookUrl']
      ..instagramUrl = json['instagramUrl']
      ..twitterUrl = json['twitterUrl']
      ..businessAccountProvider = json['businessAccountProvider']
      ..businessAccountNumber = json['businessAccountNumber']
      ..businessAccountName = json['businessAccountName']
      ..businessRegistrationType = json['businessRegistrationType']
      ..directorPhotoUrl = json['directorPhotoUrl']
      ..directorNinImageUrl = json['directorNinImageUrl']
      ..memartCertificateUrl = json['memartCertificateUrl']
      ..cacItCertificateUrl = json['cacItCertificateUrl']
      ..cacBnCertificateUrl = json['cacBnCertificateUrl']
      ..incorporationCertificateUrl = json['incorporationCertificateUrl']
      ..businessNameCertificateUrl = json['businessNameCertificateUrl']
      ..businessRegistrationNumber = json['businessRegistrationNumber']
      ..tin = json['tin']
      ..businessAddressProveType = json['businessAddressProveType']
      ..businessAddressProveUrl = json['businessAddressProveUrl']
      ..identificationType = json['identificationType']
      ..identificationUrl = json['identificationUrl']
      ..draft = json['draft'];
  }

  bool isValid() {
    return [
      merchantId,
      userBvnNumber,
      userNinNumber,
      directorFirstName,
      directorLastName,
       firstName,     
    lastName, 
      directorNinNumber,
      directorBvnNumber,
      businessName,
      businessDescription,
      businessIndustry,
      businessType,
      businessPhoneNumber,
      country,
      state,
      lga,
      city,
      streetAddress,
      usePaymentLink,
      businessAccountProvider,
      businessAccountNumber,
      businessAccountName,
      businessRegistrationType,
      directorNinImageUrl,
      memartCertificateUrl,
      cacItCertificateUrl,
      cacBnCertificateUrl,
      businessRegistrationNumber,
      tin,
      businessAddressProveType,
      identificationType,
      identificationUrl,
    ].every((element) => element != null);
  }

  bool getValues() {
    return [
      merchantId,
      userBvnNumber,
      userNinNumber,
      directorFirstName,
      directorLastName,
      directorNinNumber,
      directorBvnNumber,
      businessName,
      businessDescription,
      businessIndustry,
      businessType,
      businessPhoneNumber,
      country,
      state,
      lga,
      city,
      streetAddress,
      usePaymentLink,
      businessAccountProvider,
      businessAccountNumber,
      businessAccountName,
      businessRegistrationType,
      directorNinImageUrl,
      memartCertificateUrl,
      cacItCertificateUrl,
      cacBnCertificateUrl,
      businessRegistrationNumber,
      tin,
      businessAddressProveType,
      identificationType,
    ].every((element) {
      print(element);
      return element != null;
    });
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    void addIfNotNull(String key, dynamic value) {
      if (value != null) data[key] = value;
    }

    addIfNotNull('merchantId', merchantId);
    addIfNotNull('userBvnNumber', userBvnNumber);
    addIfNotNull('userNinNumber', userNinNumber);
    addIfNotNull('directorFirstName', directorFirstName);
    addIfNotNull('directorLastName', directorLastName);
     addIfNotNull('firstName', firstName);      
  addIfNotNull('lastName', lastName); 
    addIfNotNull('directorNinNumber', directorNinNumber);
    addIfNotNull('directorBvnNumber', directorBvnNumber);
    addIfNotNull('businessName', businessName);
    addIfNotNull('businessDescription', businessDescription);
    addIfNotNull('businessIndustry', businessIndustry);
    addIfNotNull('businessType', businessType);
    addIfNotNull('businessNationality', businessNationality);
    addIfNotNull('businessLogoUrl', businessLogoUrl);
    addIfNotNull('businessEmail', businessEmail);
    addIfNotNull('businessPhoneNumber', businessPhoneNumber);
    addIfNotNull('country', country);
    addIfNotNull('state', state);
    addIfNotNull('lga', lga);
    addIfNotNull('city', city);
    addIfNotNull('streetAddress', streetAddress);
    addIfNotNull('usePaymentLink', usePaymentLink);
    addIfNotNull('websiteLink', websiteLink);
    addIfNotNull('appLink', appLink);
    addIfNotNull('facebookUrl', facebookUrl);
    addIfNotNull('instagramUrl', instagramUrl);
    addIfNotNull('twitterUrl', twitterUrl);
    addIfNotNull('businessAccountProvider', businessAccountProvider);
    addIfNotNull('businessAccountNumber', businessAccountNumber);
    addIfNotNull('businessAccountName', businessAccountName);
    addIfNotNull('businessRegistrationType', businessRegistrationType);
    addIfNotNull('directorPhotoUrl', directorPhotoUrl);
    addIfNotNull('directorNinImageUrl', directorNinImageUrl);
    addIfNotNull('memartCertificateUrl', memartCertificateUrl);
    addIfNotNull('cacItCertificateUrl', cacItCertificateUrl);
    addIfNotNull('cacBnCertificateUrl', cacBnCertificateUrl);
    addIfNotNull('incorporationCertificateUrl', incorporationCertificateUrl);
    addIfNotNull('businessNameCertificateUrl', businessNameCertificateUrl);
    addIfNotNull('businessRegistrationNumber', businessRegistrationNumber);
    addIfNotNull('tin', tin);
    addIfNotNull('businessAddressProveType', businessAddressProveType);
    addIfNotNull('businessAddressProveUrl', businessAddressProveUrl);
    addIfNotNull('identificationType', identificationType);
    addIfNotNull('identificationUrl', identificationUrl);
    addIfNotNull('draft', draft);

    return data;
  }
}
