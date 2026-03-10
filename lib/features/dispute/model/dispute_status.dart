/// status : "MERCHANT_WON"
/// count : 13

class DisputeStatus {
  DisputeStatus({
      String? status, 
      num? count,}){
    _status = status;
    _count = count;
}

  DisputeStatus.fromJson(dynamic json) {
    _status = json['status'];
    _count = json['count'];
  }
  String? _status;
  num? _count;
DisputeStatus copyWith({  String? status,
  num? count,
}) => DisputeStatus(  status: status ?? _status,
  count: count ?? _count,
);
  String? get status => _status;
  num? get count => _count;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    map['count'] = _count;
    return map;
  }

  static List<DisputeStatus> listFromJson(List? list) {  if (list == null) return [];  if (list.isEmpty) return [];  return list.map((item) => DisputeStatus.fromJson(item)).toList();}

}