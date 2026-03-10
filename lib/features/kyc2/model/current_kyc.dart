// To parse this JSON data, do
//
//     final kycLevelModel = kycLevelModelFromJson(jsonString);

import 'dart:convert';

class KycLevelModel {
    int? id;
    int? customerId;
    KycTier kycTier;
    bool? isActive;
    bool? isDeleted;
    String? createdBy;
    DateTime createdAt;
    String? modifiedBy;
    DateTime modifiedAt;

    KycLevelModel({
        required this.id,
        required this.customerId,
        required this.kycTier,
        required this.isActive,
        required this.isDeleted,
        this.createdBy,
        required this.createdAt,
         this.modifiedBy,
        required this.modifiedAt,
        
    });

    KycLevelModel copyWith({
        int? id,
        int? customerId,
        KycTier? kycTier,
        bool? isActive,
        bool? isDeleted,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
    }) => 
        KycLevelModel(
            id: id ?? this.id,
            customerId: customerId ?? this.customerId,
            kycTier: kycTier ?? this.kycTier,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
        );

    factory KycLevelModel.fromRawJson(String str) => KycLevelModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory KycLevelModel.fromJson(Map<String, dynamic> json) => KycLevelModel(
        id: json["id"],
        customerId: json["customerId"],
        kycTier: KycTier.fromJson(json["kycTier"]),
        isActive: json["isActive"],
        isDeleted: json["isDeleted"],
        createdBy: json["createdBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: DateTime.parse(json["modifiedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "customerId": customerId,
        "kycTier": kycTier.toJson(),
        "isActive": isActive,
        "isDeleted": isDeleted,
        "createdBy": createdBy,
        "createdAt": createdAt.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt.toIso8601String(),
    };
}

class KycTier {
    int id;
    String name;
    num orderLevel;
    num singleTransactionLimit;
    num dailyTransactionLimit;
    num dailyTransactionLimitCount;
    bool isActive;
    bool isDeleted;
    String createdBy;
    DateTime createdAt;
    String modifiedBy;
    DateTime modifiedAt;

    KycTier({
        required this.id,
        required this.name,
        required this.orderLevel,
        required this.singleTransactionLimit,
        required this.dailyTransactionLimit,
        required this.dailyTransactionLimitCount,
        required this.isActive,
        required this.isDeleted,
        required this.createdBy,
        required this.createdAt,
        required this.modifiedBy,
        required this.modifiedAt,
    });

    KycTier copyWith({
        int? id,
        String? name,
        int? orderLevel,
        int? singleTransactionLimit,
        int? dailyTransactionLimit,
        int? dailyTransactionLimitCount,
        bool? isActive,
        bool? isDeleted,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
    }) => 
        KycTier(
            id: id ?? this.id,
            name: name ?? this.name,
            orderLevel: orderLevel ?? this.orderLevel,
            singleTransactionLimit: singleTransactionLimit ?? this.singleTransactionLimit,
            dailyTransactionLimit: dailyTransactionLimit ?? this.dailyTransactionLimit,
            dailyTransactionLimitCount: dailyTransactionLimitCount ?? this.dailyTransactionLimitCount,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
        );

    factory KycTier.fromRawJson(String str) => KycTier.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory KycTier.fromJson(Map<String, dynamic> json) => KycTier(
        id: json["id"],
        name: json["name"],
        orderLevel: json["orderLevel"],
        singleTransactionLimit: json["singleTransactionLimit"],
        dailyTransactionLimit: json["dailyTransactionLimit"],
        dailyTransactionLimitCount: json["dailyTransactionLimitCount"],
        isActive: json["isActive"],
        isDeleted: json["isDeleted"],
        createdBy: json["createdBy"],
        createdAt: DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: DateTime.parse(json["modifiedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "orderLevel": orderLevel,
        "singleTransactionLimit": singleTransactionLimit,
        "dailyTransactionLimit": dailyTransactionLimit,
        "dailyTransactionLimitCount": dailyTransactionLimitCount,
        "isActive": isActive,
        "isDeleted": isDeleted,
        "createdBy": createdBy,
        "createdAt": createdAt.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt.toIso8601String(),
    };
}
