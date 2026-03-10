// To parse this JSON data, do
//
//     final corporateKycModel = corporateKycModelFromJson(jsonString);

import 'dart:convert';

class CorporateKycModel {
    num? id;
    String? userId;
    String? profileId;
    num? businessRequirementId;
    num? transactionLimit;
    KycTier? kycTier;
    dynamic reason;
    String? reference;
    String? email;
    String? mobile;
    String? name;
    String? dataType;
    String? status;
    bool? isActive;
    bool? isDeleted;
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;

    CorporateKycModel({
        this.id,
        this.userId,
        this.profileId,
        this.businessRequirementId,
        this.transactionLimit,
        this.kycTier,
        this.reason,
        this.reference,
        this.email,
        this.mobile,
        this.name,
        this.dataType,
        this.status,
        this.isActive,
        this.isDeleted,
        this.createdBy,
        this.createdAt,
        this.modifiedBy,
        this.modifiedAt,
    });

    CorporateKycModel copyWith({
        int? id,
        String? userId,
        String? profileId,
        int? businessRequirementId,
        int? transactionLimit,
        KycTier? kycTier,
        dynamic reason,
        String? reference,
        String? email,
        String? mobile,
        String? name,
        String? dataType,
        String? status,
        bool? isActive,
        bool? isDeleted,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
    }) => 
        CorporateKycModel(
            id: id ?? this.id,
            userId: userId ?? this.userId,
            profileId: profileId ?? this.profileId,
            businessRequirementId: businessRequirementId ?? this.businessRequirementId,
            transactionLimit: transactionLimit ?? this.transactionLimit,
            kycTier: kycTier ?? this.kycTier,
            reason: reason ?? this.reason,
            reference: reference ?? this.reference,
            email: email ?? this.email,
            mobile: mobile ?? this.mobile,
            name: name ?? this.name,
            dataType: dataType ?? this.dataType,
            status: status ?? this.status,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
        );

    factory CorporateKycModel.fromRawJson(String str) => CorporateKycModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CorporateKycModel.fromJson(Map<String, dynamic> json) => CorporateKycModel(
        id: json["id"],
        userId: json["userId"],
        profileId: json["profileId"],
        businessRequirementId: json["businessRequirementId"],
        transactionLimit: json["transactionLimit"],
        kycTier: json["kycTier"] == null ? null : KycTier.fromJson(json["kycTier"]),
        reason: json["reason"],
        reference: json["reference"],
        email: json["email"],
        mobile: json["mobile"],
        name: json["name"],
        dataType: json["dataType"],
        status: json["status"],
        isActive: json["isActive"],
        isDeleted: json["isDeleted"],
        createdBy: json["createdBy"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: json["modifiedAt"] == null ? null : DateTime.parse(json["modifiedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "userId": userId,
        "profileId": profileId,
        "businessRequirementId": businessRequirementId,
        "transactionLimit": transactionLimit,
        "kycTier": kycTier?.toJson(),
        "reason": reason,
        "reference": reference,
        "email": email,
        "mobile": mobile,
        "name": name,
        "dataType": dataType,
        "status": status,
        "isActive": isActive,
        "isDeleted": isDeleted,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
    };
}

class KycTier {
    num? id;
    String? name;
    num? orderLevel;
    num? singleTransactionLimit;
    num? dailyTransactionLimit;
    num? dailyTransactionLimitCount;
    bool? isActive;
    bool? isDeleted;
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;

    KycTier({
        this.id,
        this.name,
        this.orderLevel,
        this.singleTransactionLimit,
        this.dailyTransactionLimit,
        this.dailyTransactionLimitCount,
        this.isActive,
        this.isDeleted,
        this.createdBy,
        this.createdAt,
        this.modifiedBy,
        this.modifiedAt,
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
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: json["modifiedAt"] == null ? null : DateTime.parse(json["modifiedAt"]),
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
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
    };
}
