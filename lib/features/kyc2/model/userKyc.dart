// To parse this JSON data, do
//
//     final userKycModel = userKycModelFromJson(jsonString);

import 'dart:convert';

class UserKycModel {
  List<Tier> tier1;
  List<Tier> tier2;
  List<Tier> tier3;
  List<Tier> tier4;

  UserKycModel({
    required this.tier1,
    required this.tier2,
    required this.tier3,
    required this.tier4,
  });

  UserKycModel copyWith({
    List<Tier>? tier1,
    List<Tier>? tier2,
    List<Tier>? tier3,
    List<Tier>? tier4,
  }) =>
      UserKycModel(
        tier1: tier1 ?? this.tier1,
        tier2: tier2 ?? this.tier2,
        tier3: tier3 ?? this.tier3,
        tier4: tier4 ?? this.tier4,
      );

  factory UserKycModel.fromRawJson(String str) =>
      UserKycModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserKycModel.fromJson(Map<String, dynamic> json) => UserKycModel(
        tier1: List<Tier>.from(json["tier1"].map((x) => Tier.fromJson(x))),
        tier2: List<Tier>.from(json["tier2"].map((x) => Tier.fromJson(x))),
        tier3: List<Tier>.from(json["tier3"].map((x) => Tier.fromJson(x))),
        tier4: List<Tier>.from(json["tier4"].map((x) => Tier.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tier1": List<dynamic>.from(tier1.map((x) => x.toJson())),
        "tier2": List<dynamic>.from(tier2.map((x) => x.toJson())),
        "tier3": List<dynamic>.from(tier3.map((x) => x.toJson())),
        "tier4": List<dynamic>.from(tier4.map((x) => x.toJson())),
      };
}

class Tier {
  num id;
  num customerId;
  num kycTierId;
  num kycTierRequirementId;
  String requirementName;
  String requirementType;
  String tierName;
  num kycLevel;
  num singleTransactionLimit;
  num dailyTransactionLimit;
  num dailyTransactionLimitCount;
  dynamic reason;
  String? verificationReference;
  String? attachment;
  String status;
  String description;

  Tier({
    required this.id,
    required this.customerId,
    required this.kycTierId,
    required this.kycTierRequirementId,
    required this.requirementName,
    required this.requirementType,
    required this.tierName,
    required this.kycLevel,
    required this.singleTransactionLimit,
    required this.dailyTransactionLimit,
    required this.dailyTransactionLimitCount,
    this.reason,
    this.verificationReference,
    this.attachment,
    required this.status,
    required this.description,
  });

  Tier copyWith({
    int? id,
    int? customerId,
    int? kycTierId,
    int? kycTierRequirementId,
    String? requirementName,
    String? requirementType,
    String? tierName,
    int? kycLevel,
    int? singleTransactionLimit,
    int? dailyTransactionLimit,
    int? dailyTransactionLimitCount,
    dynamic reason,
    String? verificationReference,
    String? attachment,
    String? status,
    String? description,
  }) =>
      Tier(
        id: id ?? this.id,
        customerId: customerId ?? this.customerId,
        kycTierId: kycTierId ?? this.kycTierId,
        kycTierRequirementId: kycTierRequirementId ?? this.kycTierRequirementId,
        requirementName: requirementName ?? this.requirementName,
        requirementType: requirementType ?? this.requirementType,
        tierName: tierName ?? this.tierName,
        kycLevel: kycLevel ?? this.kycLevel,
        singleTransactionLimit:
            singleTransactionLimit ?? this.singleTransactionLimit,
        dailyTransactionLimit:
            dailyTransactionLimit ?? this.dailyTransactionLimit,
        dailyTransactionLimitCount:
            dailyTransactionLimitCount ?? this.dailyTransactionLimitCount,
        reason: reason ?? this.reason,
        verificationReference:
            verificationReference ?? this.verificationReference,
        attachment: attachment ?? this.attachment,
        status: status ?? this.status,
        description: description ?? this.description,
      );

  factory Tier.fromRawJson(String str) => Tier.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Tier.fromJson(Map<String, dynamic> json) => Tier(
        id: json["id"],
        customerId: json["customerId"],
        kycTierId: json["kycTierId"],
        kycTierRequirementId: json["kycTierRequirementId"],
        requirementName: json["requirementName"],
        requirementType: json["requirementType"],
        tierName: json["tierName"],
        kycLevel: json["kycLevel"],
        singleTransactionLimit: json["singleTransactionLimit"],
        dailyTransactionLimit: json["dailyTransactionLimit"],
        dailyTransactionLimitCount: json["dailyTransactionLimitCount"],
        reason: json["reason"],
        verificationReference: json["verificationReference"],
        attachment: json["attachment"],
        status: json["status"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "customerId": customerId,
        "kycTierId": kycTierId,
        "kycTierRequirementId": kycTierRequirementId,
        "requirementName": requirementName,
        "requirementType": requirementType,
        "tierName": tierName,
        "kycLevel": kycLevel,
        "singleTransactionLimit": singleTransactionLimit,
        "dailyTransactionLimit": dailyTransactionLimit,
        "dailyTransactionLimitCount": dailyTransactionLimitCount,
        "reason": reason,
        "verificationReference": verificationReference,
        "attachment": attachment,
        "status": status,
        "description": description,
      };
}
