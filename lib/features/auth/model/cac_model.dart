import 'dart:convert';

class CacData {
    dynamic id;
    String? name;
   dynamic internationalNumber;
   dynamic localNumber;
    dynamic countryId;
    dynamic accountingAuthorityId;
    List<String>? alternateNames;
    DateTime? createdAt;
    DateTime? updatedAt;
    DateTime? dateCreated;
   dynamic shortName;
    dynamic brandName;
   dynamic canSellShares;
   dynamic address;
    dynamic hasPublicDebt;
    dynamic statusText;
    dynamic paysVat;
   dynamic vatNumber;
    DateTime? vatDate;
    DateTime? vatCancelDate;
   dynamic exciseNumber;
    dynamic exciseDate;
   dynamic exciseCancelDate;
   dynamic activityDescription;
    Country? country;

    CacData({
        this.id,
        this.name,
        this.internationalNumber,
        this.localNumber,
        this.countryId,
        this.accountingAuthorityId,
        this.alternateNames,
        this.createdAt,
        this.updatedAt,
        this.dateCreated,
        this.shortName,
        this.brandName,
        this.canSellShares,
        this.address,
        this.hasPublicDebt,
        this.statusText,
        this.paysVat,
        this.vatNumber,
        this.vatDate,
        this.vatCancelDate,
        this.exciseNumber,
        this.exciseDate,
        this.exciseCancelDate,
        this.activityDescription,
        this.country,
    });

    CacData copyWith({
        String? id,
        String? name,
        String? internationalNumber,
        String? localNumber,
        String? countryId,
        String? accountingAuthorityId,
        List<String>? alternateNames,
        DateTime? createdAt,
        DateTime? updatedAt,
        DateTime? dateCreated,
        String? shortName,
        String? brandName,
        String? canSellShares,
        String? address,
        String? hasPublicDebt,
        String? statusText,
        String? paysVat,
        String? vatNumber,
        DateTime? vatDate,
        DateTime? vatCancelDate,
        String? exciseNumber,
        DateTime? exciseDate,
        DateTime? exciseCancelDate,
        String? activityDescription,
        Country? country,
    }) => 
        CacData(
            id: id ?? this.id,
            name: name ?? this.name,
            internationalNumber: internationalNumber ?? this.internationalNumber,
            localNumber: localNumber ?? this.localNumber,
            countryId: countryId ?? this.countryId,
            accountingAuthorityId: accountingAuthorityId ?? this.accountingAuthorityId,
            alternateNames: alternateNames ?? this.alternateNames,
            createdAt: createdAt ?? this.createdAt,
            updatedAt: updatedAt ?? this.updatedAt,
            dateCreated: dateCreated ?? this.dateCreated,
            shortName: shortName ?? this.shortName,
            brandName: brandName ?? this.brandName,
            canSellShares: canSellShares ?? this.canSellShares,
            address: address ?? this.address,
            hasPublicDebt: hasPublicDebt ?? this.hasPublicDebt,
            statusText: statusText ?? this.statusText,
            paysVat: paysVat ?? this.paysVat,
            vatNumber: vatNumber ?? this.vatNumber,
            vatDate: vatDate ?? this.vatDate,
            vatCancelDate: vatCancelDate ?? this.vatCancelDate,
            exciseNumber: exciseNumber ?? this.exciseNumber,
            exciseDate: exciseDate ?? this.exciseDate,
            exciseCancelDate: exciseCancelDate ?? this.exciseCancelDate,
            activityDescription: activityDescription ?? this.activityDescription,
            country: country ?? this.country,
        );

    factory CacData.fromRawJson(String str) => CacData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory CacData.fromJson(Map<String, dynamic> json) => CacData(
        id: json["id"],
        name: json["name"] ?? json['companyName'],
        internationalNumber: json["internationalNumber"],
        localNumber: json["localNumber"],
        countryId: json["countryId"],
        accountingAuthorityId: json["accountingAuthorityId"],
        alternateNames: json["alternateNames"] == null ? [] : List<String>.from(json["alternateNames"]!.map((x) => x)),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        dateCreated: json["dateCreated"] == null ? null : DateTime.parse(json["dateCreated"]),
        shortName: json["shortName"],
        brandName: json["brandName"],
        canSellShares: json["canSellShares"],
        address: json["address"],
        hasPublicDebt: json["hasPublicDebt"],
        statusText: json["statusText"],
        paysVat: json["paysVat"],
        vatNumber: json["vatNumber"],
        vatDate: json["vatDate"] == null ? null : DateTime.parse(json["vatDate"]),
        vatCancelDate: json["vatCancelDate"] == null ? null : DateTime.parse(json["vatCancelDate"]),
        exciseNumber: json["exciseNumber"],
        exciseDate: json["exciseDate"] == null ? null : DateTime.parse(json["exciseDate"]),
        exciseCancelDate: json["exciseCancelDate"] == null ? null : DateTime.parse(json["exciseCancelDate"]),
        activityDescription: json["activityDescription"],
        country: json["country"] == null ? null : Country.fromJson(json["country"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "internationalNumber": internationalNumber,
        "localNumber": localNumber,
        "countryId": countryId,
        "accountingAuthorityId": accountingAuthorityId,
        "alternateNames": alternateNames == null ? [] : List<dynamic>.from(alternateNames!.map((x) => x)),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "dateCreated": dateCreated?.toIso8601String(),
        "shortName": shortName,
        "brandName": brandName,
        "canSellShares": canSellShares,
        "address": address,
        "hasPublicDebt": hasPublicDebt,
        "statusText": statusText,
        "paysVat": paysVat,
        "vatNumber": vatNumber,
        "vatDate": "${vatDate!.year.toString().padLeft(4, '0')}-${vatDate!.month.toString().padLeft(2, '0')}-${vatDate!.day.toString().padLeft(2, '0')}",
        "vatCancelDate": "${vatCancelDate!.year.toString().padLeft(4, '0')}-${vatCancelDate!.month.toString().padLeft(2, '0')}-${vatCancelDate!.day.toString().padLeft(2, '0')}",
        "exciseNumber": exciseNumber,
        "exciseDate": "${exciseDate!.year.toString().padLeft(4, '0')}-${exciseDate!.month.toString().padLeft(2, '0')}-${exciseDate!.day.toString().padLeft(2, '0')}",
        "exciseCancelDate": "${exciseCancelDate!.year.toString().padLeft(4, '0')}-${exciseCancelDate!.month.toString().padLeft(2, '0')}-${exciseCancelDate!.day.toString().padLeft(2, '0')}",
        "activityDescription": activityDescription,
        "country": country?.toJson(),
    };
}

class Country {
    dynamic name;
    dynamic code;
    dynamic currency;
    List<Source>? sources;

    Country({
        this.name,
        this.code,
        this.currency,
        this.sources,
    });

    Country copyWith({
        String? name,
        String? code,
        String? currency,
        List<Source>? sources,
    }) => 
        Country(
            name: name ?? this.name,
            code: code ?? this.code,
            currency: currency ?? this.currency,
            sources: sources ?? this.sources,
        );

    factory Country.fromRawJson(String str) => Country.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Country.fromJson(Map<String, dynamic> json) => Country(
        name: json["name"],
        code: json["code"],
        currency: json["currency"],
        sources: json["sources"] == null ? [] : List<Source>.from(json["sources"]!.map((x) => Source.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "code": code,
        "currency": currency,
        "sources": sources == null ? [] : List<dynamic>.from(sources!.map((x) => x.toJson())),
    };
}

class Source {
    String? url;
    String? name;

    Source({
        this.url,
        this.name,
    });

    Source copyWith({
        String? url,
        String? name,
    }) => 
        Source(
            url: url ?? this.url,
            name: name ?? this.name,
        );

    factory Source.fromRawJson(String str) => Source.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Source.fromJson(Map<String, dynamic> json) => Source(
        url: json["url"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "url": url,
        "name": name,
    };
}
