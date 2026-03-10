// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AllCaCdocuments {
    num? id;
    num? businessRequirementId;
    String? businessName;
    String? status;
    dynamic reason;
    String? docType;
    String? docUrl;
    Director? director;
    Director? shareHolder;
    bool? isActive;
    bool? isDeleted;
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;

    AllCaCdocuments({
        this.id,
        this.businessRequirementId,
        this.businessName,
        this.status,
        this.reason,
        this.docType,
        this.docUrl,
        this.director,
        this.shareHolder,
        this.isActive,
        this.isDeleted,
        this.createdBy,
        this.createdAt,
        this.modifiedBy,
        this.modifiedAt,
    });

    AllCaCdocuments copyWith({
        int? id,
        int? businessRequirementId,
        String? businessName,
        String? status,
        dynamic reason,
        String? docType,
        String? docUrl,
        Director? director,
        Director? shareHolder,
        bool? isActive,
        bool? isDeleted,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
    }) => 
        AllCaCdocuments(
            id: id ?? this.id,
            businessRequirementId: businessRequirementId ?? this.businessRequirementId,
            businessName: businessName ?? this.businessName,
            status: status ?? this.status,
            reason: reason ?? this.reason,
            docType: docType ?? this.docType,
            docUrl: docUrl ?? this.docUrl,
            director: director ?? this.director,
            shareHolder: shareHolder ?? this.shareHolder,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
        );

    factory AllCaCdocuments.fromRawJson(String str) => AllCaCdocuments.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory AllCaCdocuments.fromJson(Map<String, dynamic> json) => AllCaCdocuments(
        id: json["id"],
        businessRequirementId: json["businessRequirementId"],
        businessName: json["businessName"],
        status: json["status"],
        reason: json["reason"],
        docType: json["docType"],
        docUrl: json["docUrl"],
        director: json["director"] == null ? null : Director.fromJson(json["director"]),
        shareHolder: json["shareHolder"] == null ? null : Director.fromJson(json["shareHolder"]),
        isActive: json["isActive"],
        isDeleted: json["isDeleted"],
        createdBy: json["createdBy"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: json["modifiedAt"] == null ? null : DateTime.parse(json["modifiedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "businessRequirementId": businessRequirementId,
        "businessName": businessName,
        "status": status,
        "reason": reason,
        "docType": docType,
        "docUrl": docUrl,
        "director": director?.toJson(),
        "shareHolder": shareHolder?.toJson(),
        "isActive": isActive,
        "isDeleted": isDeleted,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
    };

  @override
  String toString() {
    return 'AllCaCdocuments(id: $id, businessRequirementId: $businessRequirementId, businessName: $businessName, status: $status, reason: $reason, docType: $docType, docUrl: $docUrl, director: $director, shareHolder: $shareHolder, isActive: $isActive, isDeleted: $isDeleted, createdBy: $createdBy, createdAt: $createdAt, modifiedBy: $modifiedBy, modifiedAt: $modifiedAt)';
  }
}

class Director {
    num? id;
    num? businessRequirementId;
    String? status;
    String? businessName;
    String? firstName;
    String? lastName;
    String? otherName;
    String? reason;
    String? email;
    String? phone;
    String? address;
    DateTime? dob;
    dynamic gender;
    String? bvn;
    String? state;
    String? lga;
    String? nationality;
    String? nextOfKinFirstName;
    String? nextOfKinLastName;
    String? nextOfKinAddress;
    String? nextOfKinPhone;
    String? nextOfKinEmail;
    bool? isActive;
    bool? isDeleted;
    bool? canProcessBvn;
    bool? isBvnVerified;
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;
    num? ownershipCut;

    Director({
        this.id,
        this.businessRequirementId,
        this.status,
        this.businessName,
        this.firstName,
        this.lastName,
        this.otherName,
        this.reason,
        this.email,
        this.phone,
        this.address,
        this.dob,
        this.gender,
        this.bvn,
        this.state,
        this.lga,
        this.nationality,
        this.nextOfKinFirstName,
        this.nextOfKinLastName,
        this.nextOfKinAddress,
        this.nextOfKinPhone,
        this.nextOfKinEmail,
        this.isActive,
        this.isDeleted,
        this.canProcessBvn,
        this.isBvnVerified,
        this.createdBy,
        this.createdAt,
        this.modifiedBy,
        this.modifiedAt,
        this.ownershipCut,
    });

    Director copyWith({
        int? id,
        int? businessRequirementId,
        String? status,
        String? businessName,
        String? firstName,
        String? lastName,
        String? otherName,
        String? reason,
        String? email,
        String? phone,
        String? address,
        DateTime? dob,
        dynamic gender,
        String? bvn,
        String? state,
        String? lga,
        String? nationality,
        String? nextOfKinFirstName,
        String? nextOfKinLastName,
        String? nextOfKinAddress,
        String? nextOfKinPhone,
        String? nextOfKinEmail,
        bool? isActive,
        bool? isDeleted,
        bool? canProcessBvn,
        bool? isBvnVerified,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
        int? ownershipCut,
    }) => 
        Director(
            id: id ?? this.id,
            businessRequirementId: businessRequirementId ?? this.businessRequirementId,
            status: status ?? this.status,
            businessName: businessName ?? this.businessName,
            firstName: firstName ?? this.firstName,
            lastName: lastName ?? this.lastName,
            otherName: otherName ?? this.otherName,
            reason: reason ?? this.reason,
            email: email ?? this.email,
            phone: phone ?? this.phone,
            address: address ?? this.address,
            dob: dob ?? this.dob,
            gender: gender ?? this.gender,
            bvn: bvn ?? this.bvn,
            state: state ?? this.state,
            lga: lga ?? this.lga,
            nationality: nationality ?? this.nationality,
            nextOfKinFirstName: nextOfKinFirstName ?? this.nextOfKinFirstName,
            nextOfKinLastName: nextOfKinLastName ?? this.nextOfKinLastName,
            nextOfKinAddress: nextOfKinAddress ?? this.nextOfKinAddress,
            nextOfKinPhone: nextOfKinPhone ?? this.nextOfKinPhone,
            nextOfKinEmail: nextOfKinEmail ?? this.nextOfKinEmail,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            canProcessBvn: canProcessBvn ?? this.canProcessBvn,
            isBvnVerified: isBvnVerified ?? this.isBvnVerified,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
            ownershipCut: ownershipCut ?? this.ownershipCut,
        );

    factory Director.fromRawJson(String str) => Director.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Director.fromJson(Map<String, dynamic> json) => Director(
        id: json["id"],
        businessRequirementId: json["businessRequirementId"],
        status: json["status"],
        businessName: json["businessName"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        otherName: json["otherName"],
        reason: json["reason"],
        email: json["email"],
        phone: json["phone"],
        address: json["address"],
        dob: json["dob"] == null ? null : DateTime.parse(json["dob"]),
        gender: json["gender"],
        bvn: json["bvn"],
        state: json["state"],
        lga: json["lga"],
        nationality: json["nationality"],
        nextOfKinFirstName: json["nextOfKinFirstName"],
        nextOfKinLastName: json["nextOfKinLastName"],
        nextOfKinAddress: json["nextOfKinAddress"],
        nextOfKinPhone: json["nextOfKinPhone"],
        nextOfKinEmail: json["nextOfKinEmail"],
        isActive: json["isActive"],
        isDeleted: json["isDeleted"],
        canProcessBvn: json["canProcessBvn"],
        isBvnVerified: json["isBvnVerified"],
        createdBy: json["createdBy"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        modifiedBy: json["modifiedBy"],
        modifiedAt: json["modifiedAt"] == null ? null : DateTime.parse(json["modifiedAt"]),
        ownershipCut: json["ownershipCut"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "businessRequirementId": businessRequirementId,
        "status": status,
        "businessName": businessName,
        "firstName": firstName,
        "lastName": lastName,
        "otherName": otherName,
        "reason": reason,
        "email": email,
        "phone": phone,
        "address": address,
        "dob": "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
        "gender": gender,
        "bvn": bvn,
        "state": state,
        "lga": lga,
        "nationality": nationality,
        "nextOfKinFirstName": nextOfKinFirstName,
        "nextOfKinLastName": nextOfKinLastName,
        "nextOfKinAddress": nextOfKinAddress,
        "nextOfKinPhone": nextOfKinPhone,
        "nextOfKinEmail": nextOfKinEmail,
        "isActive": isActive,
        "isDeleted": isDeleted,
        "canProcessBvn": canProcessBvn,
        "isBvnVerified": isBvnVerified,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
        "ownershipCut": ownershipCut,
    };
}
