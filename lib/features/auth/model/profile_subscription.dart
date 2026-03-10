// ignore_for_file: public_member_api_docs, sort_constructors_first
// To parse this JSON data, do
//
//     final profileSubscription = profileSubscriptionFromJson(jsonString);

import 'dart:convert';

class ProfileSubscription {
    String? profileId;
    String? profileUserId;
    bool? defaultAccount;
    String? permissionId;
    String? accessType;
    bool? corporate;
    bool? cacAccount;
    List<String>? profilePermissions;
    num? transactionLimit;

    ProfileSubscription({
        this.profileId,
        this.cacAccount,
        this.profileUserId,
        this.defaultAccount,
        this.permissionId,
        this.accessType,
        this.corporate,
        this.profilePermissions,
        this.transactionLimit,
    });

    factory ProfileSubscription.fromRawJson(String str) => ProfileSubscription.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory ProfileSubscription.fromJson(Map<String, dynamic> json) => ProfileSubscription(
      cacAccount: json["cacAccount"]?? false,
        profileId: json["profileId"],
        profileUserId: json["profileUserId"],
        defaultAccount: json["defaultAccount"],
        permissionId: json["permissionId"],
        accessType: json["accessType"],
        corporate: json["corporate"],
        profilePermissions: json["profilePermissions"] == null ? [] : List<String>.from(json["profilePermissions"]!.map((x) => x)),
        transactionLimit: json["transactionLimit"],
    );

    Map<String, dynamic> toJson() => {
        "profileId": profileId,
        "profileUserId": profileUserId,
        "defaultAccount": defaultAccount,
        "permissionId": permissionId,
        "accessType": accessType,
        "corporate": corporate,
        "profilePermissions": profilePermissions == null ? [] : List<dynamic>.from(profilePermissions!.map((x) => x)),
        "transactionLimit": transactionLimit,
    };

  @override
  String toString() {
    return 'ProfileSubscription(profileId: $profileId, profileUserId: $profileUserId, defaultAccount: $defaultAccount, permissionId: $permissionId, accessType: $accessType, corporate: $corporate, cacAccount: $cacAccount, profilePermissions: $profilePermissions, transactionLimit: $transactionLimit)';
  }
}
