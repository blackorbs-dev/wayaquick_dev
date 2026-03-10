// ignore_for_file: public_member_api_docs, sort_constructors_first
// To parse this JSON data, do
//
//     final directorAndShareHolders = directorAndShareHoldersFromJson(jsonString);

import 'dart:convert';

class DirectorAndShareHolders {
    num? id;
    String? userId;
    String? profileId;
    String? status;
    String? name;
    String? address;
    String? phone;
    String? email;
    String? businessType;
    dynamic registrationNumber;
    DateTime? incorporationDate;
    String? contactPersonName;
    String? contactPersonEmail;
    String? contactPersonAddress;
    String? designationOfContactPerson;
    List<Director>? directors;
    List<Director>? shareHolders;
    bool? isActive;
    bool? isDeleted;
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;
     

    DirectorAndShareHolders({
        this.id,
        this.userId,
        this.profileId,
        this.status,
        this.name,
        this.address,
        this.phone,
        this.email,
        this.businessType,
        this.registrationNumber,
        this.incorporationDate,
        this.contactPersonName,
        this.contactPersonEmail,
        this.contactPersonAddress,
        this.designationOfContactPerson,
        this.directors,
        this.shareHolders,
        this.isActive,
        this.isDeleted,
        this.createdBy,
        this.createdAt,
        this.modifiedBy,
        this.modifiedAt,
       
    });

    DirectorAndShareHolders copyWith({
        int? id,
        String? userId,
        String? profileId,
        String? status,
        String? name,
        String? address,
        String? phone,
        String? email,
        String? businessType,
       
        dynamic registrationNumber,
        DateTime? incorporationDate,
        String? contactPersonName,
        String? contactPersonEmail,
        String? contactPersonAddress,
        String? designationOfContactPerson,
        List<Director>? directors,
        List<Director>? shareHolders,
        bool? isActive,
        bool? isDeleted,
        String? createdBy,
        DateTime? createdAt,
        String? modifiedBy,
        DateTime? modifiedAt,
    }) => 
        DirectorAndShareHolders(
            id: id ?? this.id,
            userId: userId ?? this.userId,
            profileId: profileId ?? this.profileId,
            status: status ?? this.status,
            name: name ?? this.name,
            address: address ?? this.address,
            phone: phone ?? this.phone,
            email: email ?? this.email,
            businessType: businessType ?? this.businessType,
            registrationNumber: registrationNumber ?? this.registrationNumber,
            incorporationDate: incorporationDate ?? this.incorporationDate,
            contactPersonName: contactPersonName ?? this.contactPersonName,
            contactPersonEmail: contactPersonEmail ?? this.contactPersonEmail,
            contactPersonAddress: contactPersonAddress ?? this.contactPersonAddress,
            designationOfContactPerson: designationOfContactPerson ?? this.designationOfContactPerson,
            directors: directors ?? this.directors,
            shareHolders: shareHolders ?? this.shareHolders,
            isActive: isActive ?? this.isActive,
            isDeleted: isDeleted ?? this.isDeleted,
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
        );

    factory DirectorAndShareHolders.fromRawJson(String str) => DirectorAndShareHolders.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DirectorAndShareHolders.fromJson(Map<String, dynamic> json) => DirectorAndShareHolders(
        id: json["id"],
        userId: json["userId"],
        profileId: json["profileId"],
        status: json["status"],
        name: json["name"],
        address: json["address"],
        phone: json["phone"],
        email: json["email"],
        
        businessType: json["businessType"],
        registrationNumber: json["registrationNumber"],
        incorporationDate: json["incorporationDate"] == null ? null : DateTime.parse(json["incorporationDate"]),
        contactPersonName: json["contactPersonName"],
        contactPersonEmail: json["contactPersonEmail"],
        contactPersonAddress: json["contactPersonAddress"],
        designationOfContactPerson: json["designationOfContactPerson"],
        directors: json["directors"] == null ? [] : List<Director>.from(json["directors"]!.map((x) => Director.fromJson(x))),
        shareHolders: json["shareHolders"] == null ? [] : List<Director>.from(json["shareHolders"]!.map((x) => Director.fromJson(x))),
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
        "status": status,
        "name": name,
        "address": address,
        "phone": phone,
        "email": email,
        "businessType": businessType,
        "registrationNumber": registrationNumber,
        "incorporationDate": "${incorporationDate!.year.toString().padLeft(4, '0')}-${incorporationDate!.month.toString().padLeft(2, '0')}-${incorporationDate!.day.toString().padLeft(2, '0')}",
        "contactPersonName": contactPersonName,
        "contactPersonEmail": contactPersonEmail,
        "contactPersonAddress": contactPersonAddress,
        "designationOfContactPerson": designationOfContactPerson,
        "directors": directors == null ? [] : List<dynamic>.from(directors!.map((x) => x.toJson())),
        "shareHolders": shareHolders == null ? [] : List<dynamic>.from(shareHolders!.map((x) => x.toJson())),
        "isActive": isActive,
        "isDeleted": isDeleted,
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
    };
}

class Director {
  bool? canProcessBvn;
   num? id;
   num? businessRequirementId;
    String? status;
    String? businessName;
    String? firstName;
    String? lastName;
    String? otherName;
    dynamic reason;
    String? email;
    String? phone;
    String? address;
    DateTime? dob;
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
    String? createdBy;
    DateTime? createdAt;
    String? modifiedBy;
    DateTime? modifiedAt;
    num? ownershipCut;

    Director({
      this.canProcessBvn,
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
        dynamic reason,
        String? email,
        String? phone,
        String? address,
        DateTime? dob,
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
            createdBy: createdBy ?? this.createdBy,
            createdAt: createdAt ?? this.createdAt,
            modifiedBy: modifiedBy ?? this.modifiedBy,
            modifiedAt: modifiedAt ?? this.modifiedAt,
            ownershipCut: ownershipCut ?? this.ownershipCut,
        );

    factory Director.fromRawJson(String str) => Director.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Director.fromJson(Map<String, dynamic> json) => Director(
      canProcessBvn: json['canProcessBvn'],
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
        "createdBy": createdBy,
        "createdAt": createdAt?.toIso8601String(),
        "modifiedBy": modifiedBy,
        "modifiedAt": modifiedAt?.toIso8601String(),
        "ownershipCut": ownershipCut,
    };

  @override
  String toString() {
    return 'Director(canProcessBvn: $canProcessBvn, id: $id, businessRequirementId: $businessRequirementId, status: $status, businessName: $businessName, firstName: $firstName, lastName: $lastName, otherName: $otherName, reason: $reason, email: $email, phone: $phone, address: $address, dob: $dob, bvn: $bvn, state: $state, lga: $lga, nationality: $nationality, nextOfKinFirstName: $nextOfKinFirstName, nextOfKinLastName: $nextOfKinLastName, nextOfKinAddress: $nextOfKinAddress, nextOfKinPhone: $nextOfKinPhone, nextOfKinEmail: $nextOfKinEmail, isActive: $isActive, isDeleted: $isDeleted, createdBy: $createdBy, createdAt: $createdAt, modifiedBy: $modifiedBy, modifiedAt: $modifiedAt, ownershipCut: $ownershipCut)';
  }
}
