class GetBanksListModel {
  final String? code;
  final String? name;
  final String? id;
  final bool status;
  final bool requestStatus;

  GetBanksListModel({
    this.code,
    this.name,
    this.id,
    this.status = false,
    this.requestStatus = false,
  });

  factory GetBanksListModel.fromJson(Map<String, dynamic> json) {
    return GetBanksListModel(
      code: json['code']?.toString(),
      name: json['name']?.toString(),
      id: json['id']?.toString(),
      status: json['status'] is bool ? json['status'] as bool : (json['status']?.toString().toLowerCase() == 'true'),
      requestStatus: json['requestStatus'] is bool
          ? json['requestStatus'] as bool
          : (json['requestStatus']?.toString().toLowerCase() == 'true'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'id': id,
      'status': status,
      'requestStatus': requestStatus,
    };
  }
}
