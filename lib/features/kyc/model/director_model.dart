class DirectorModel {
  DirectorModel({
    required this.code,
    required this.message,
    required this.data,
    required this.date,
  });

  final String? code;
  final String? message;
  final DirectorData? data;
  final DateTime? date;

  factory DirectorModel.fromJson(Map<String, dynamic> json) {
    return DirectorModel(
      code: json["code"],
      message: json["message"],
      data: json["data"] == null ? null : DirectorData.fromJson(json["data"]),
      date: DateTime.tryParse(json["date"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
        "data": data?.toJson(),
        "date": date?.toIso8601String(),
      };
}

class DirectorData {
  DirectorData({
    this.id,
    this.firstName,
    this.lastName,
    this.ninNumber,
    this.bvnNumber,
    this.ninApproved,
    this.bvnApproved,
    this.merchantId,
    this.directorPhotoUrl,
    this.directorNinImageUrl,
    this.createdAt,
    this.updatedAt,
  });

  final int? id;
  final String? firstName;
  final String? lastName;
  final int? ninNumber;
  final int? bvnNumber;
  final bool? ninApproved;
  final bool? bvnApproved;
  final String? merchantId;
  final String? directorPhotoUrl;
  final String? directorNinImageUrl;
  final dynamic createdAt;
  final DateTime? updatedAt;

  factory DirectorData.fromJson(Map<String, dynamic> json) {
    return DirectorData(
      id: json["id"],
      firstName: json["firstName"],
      lastName: json["lastName"],
      ninNumber: json["ninNumber"],
      bvnNumber: json["bvnNumber"],
      ninApproved: json["ninApproved"],
      bvnApproved: json["bvnApproved"],
      merchantId: json["merchantId"],
      directorPhotoUrl: json["directorPhotoUrl"],
      directorNinImageUrl: json["directorNinImageUrl"],
      createdAt: json["createdAt"],
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "firstName": firstName,
        "lastName": lastName,
        "ninNumber": ninNumber,
        "bvnNumber": bvnNumber,
        "ninApproved": ninApproved,
        "bvnApproved": bvnApproved,
        "merchantId": merchantId,
        "directorPhotoUrl": directorPhotoUrl,
        "directorNinImageUrl": directorNinImageUrl,
        "createdAt": createdAt,
        "updatedAt": updatedAt?.toIso8601String(),
      };
}
