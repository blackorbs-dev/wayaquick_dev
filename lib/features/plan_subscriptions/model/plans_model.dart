
class PlansModel {
  PlansModel({
      String? planId, 
      String? merchantId, 
      String? planName, 
      String? planDescription, 
      num? planAmount, 
      String? interval, 
      num? totalCount, 
      String? currency, 
      dynamic dateDeleted, 
      String? createdAt, 
      num? createdBy, 
      dynamic deletedBy, 
      dynamic otherDetailsJSON, 
      String? status, 
      bool? deleted, 
      dynamic dateModified, 
      dynamic modifiedBy, 
      num? totalRevenueGenerated, 
      String? merchantKeyMode,}){
    _planId = planId;
    _merchantId = merchantId;
    _planName = planName;
    _planDescription = planDescription;
    _planAmount = planAmount;
    _interval = interval;
    _totalCount = totalCount;
    _currency = currency;
    _dateDeleted = dateDeleted;
    _createdAt = createdAt;
    _createdBy = createdBy;
    _deletedBy = deletedBy;
    _otherDetailsJSON = otherDetailsJSON;
    _status = status;
    _deleted = deleted;
    _dateModified = dateModified;
    _modifiedBy = modifiedBy;
    _totalRevenueGenerated = totalRevenueGenerated;
    _merchantKeyMode = merchantKeyMode;
}

  PlansModel.fromJson(dynamic json) {
    _planId = json['planId'];
    _merchantId = json['merchantId'];
    _planName = json['planName'];
    _planDescription = json['planDescription'];
    _planAmount = json['planAmount'];
    _interval = json['interval'];
    _totalCount = json['totalCount'];
    _currency = json['currency'];
    _dateDeleted = json['dateDeleted'];
    _createdAt = json['createdAt'];
    _createdBy = json['createdBy'];
    _deletedBy = json['deletedBy'];
    _otherDetailsJSON = json['otherDetailsJSON'];
    _status = json['status'];
    _deleted = json['deleted'];
    _dateModified = json['dateModified'];
    _modifiedBy = json['modifiedBy'];
    _totalRevenueGenerated = json['totalRevenueGenerated'];
    _merchantKeyMode = json['merchantKeyMode'];
  }
  String? _planId;
  String? _merchantId;
  String? _planName;
  String? _planDescription;
  num? _planAmount;
  String? _interval;
  num? _totalCount;
  String? _currency;
  dynamic _dateDeleted;
  String? _createdAt;
  num? _createdBy;
  dynamic _deletedBy;
  dynamic _otherDetailsJSON;
  String? _status;
  bool? _deleted;
  dynamic _dateModified;
  dynamic _modifiedBy;
  num? _totalRevenueGenerated;
  String? _merchantKeyMode;
PlansModel copyWith({  String? planId,
  String? merchantId,
  String? planName,
  String? planDescription,
  num? planAmount,
  String? interval,
  num? totalCount,
  String? currency,
  dynamic dateDeleted,
  String? createdAt,
  num? createdBy,
  dynamic deletedBy,
  dynamic otherDetailsJSON,
  String? status,
  bool? deleted,
  dynamic dateModified,
  dynamic modifiedBy,
  num? totalRevenueGenerated,
  String? merchantKeyMode,
}) => PlansModel(  planId: planId ?? _planId,
  merchantId: merchantId ?? _merchantId,
  planName: planName ?? _planName,
  planDescription: planDescription ?? _planDescription,
  planAmount: planAmount ?? _planAmount,
  interval: interval ?? _interval,
  totalCount: totalCount ?? _totalCount,
  currency: currency ?? _currency,
  dateDeleted: dateDeleted ?? _dateDeleted,
  createdAt: createdAt ?? _createdAt,
  createdBy: createdBy ?? _createdBy,
  deletedBy: deletedBy ?? _deletedBy,
  otherDetailsJSON: otherDetailsJSON ?? _otherDetailsJSON,
  status: status ?? _status,
  deleted: deleted ?? _deleted,
  dateModified: dateModified ?? _dateModified,
  modifiedBy: modifiedBy ?? _modifiedBy,
  totalRevenueGenerated: totalRevenueGenerated ?? _totalRevenueGenerated,
  merchantKeyMode: merchantKeyMode ?? _merchantKeyMode,
);
  String? get planId => _planId;
  String? get merchantId => _merchantId;
  String? get planName => _planName;
  String? get planDescription => _planDescription;
  num? get planAmount => _planAmount;
  String? get interval => _interval;
  num? get totalCount => _totalCount;
  String? get currency => _currency;
  dynamic get dateDeleted => _dateDeleted;
  String? get createdAt => _createdAt;
  num? get createdBy => _createdBy;
  dynamic get deletedBy => _deletedBy;
  dynamic get otherDetailsJSON => _otherDetailsJSON;
  String? get status => _status;
  bool? get deleted => _deleted;
  dynamic get dateModified => _dateModified;
  dynamic get modifiedBy => _modifiedBy;
  num? get totalRevenueGenerated => _totalRevenueGenerated;
  String? get merchantKeyMode => _merchantKeyMode;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['planId'] = _planId;
    map['merchantId'] = _merchantId;
    map['planName'] = _planName;
    map['planDescription'] = _planDescription;
    map['planAmount'] = _planAmount;
    map['interval'] = _interval;
    map['totalCount'] = _totalCount;
    map['currency'] = _currency;
    map['dateDeleted'] = _dateDeleted;
    map['createdAt'] = _createdAt;
    map['createdBy'] = _createdBy;
    map['deletedBy'] = _deletedBy;
    map['otherDetailsJSON'] = _otherDetailsJSON;
    map['status'] = _status;
    map['deleted'] = _deleted;
    map['dateModified'] = _dateModified;
    map['modifiedBy'] = _modifiedBy;
    map['totalRevenueGenerated'] = _totalRevenueGenerated;
    map['merchantKeyMode'] = _merchantKeyMode;
    return map;
  }

  static List<PlansModel> listFromJson(List? list) {  if (list == null) return [];  if (list.isEmpty) return [];  return list.map((item) => PlansModel.fromJson(item)).toList();}


}