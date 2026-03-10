import 'dart:convert';

class PlanModel {
  String? planName;
  String? planStatus;
  String? planId;
  String? merchantId;
  String? planAmount;
  String? planDescription;
  String? dateCreated;
  String? totalRevenue;
  String? noOfPayment;
  String? planInterval;

  PlanModel({
    this.planName,
    this.planStatus,
    this.planId,
    this.merchantId,
    this.planDescription,
    this.dateCreated,
    this.planAmount,
    this.totalRevenue,
    this.noOfPayment,
    this.planInterval,
});

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    if(planName !=null){
      result.addAll({'planName': planName});
    }
    if(planStatus !=null) {
      result.addAll({'status': planStatus});
    }
    if(planId !=null){
      result.addAll({'planId': planId});
    }
    if(planAmount !=null){
      result.addAll({'planAmount': planAmount});
    }
    if(merchantId !=null) {
      result.addAll({'merchantId': merchantId});
    }
    if(planDescription !=null) {
      result.addAll({'planDescription': planDescription});
    }
    if(dateCreated !=null) {
      result.addAll({'createdAt': dateCreated});
    }
    if(totalRevenue !=null) {
      result.addAll({'totalRevenueGenerated': totalRevenue});
    }
    if(noOfPayment !=null) {
      result.addAll({'totalCount': noOfPayment});
    }
    if(planInterval !=null) {
      result.addAll({'interval': planInterval});
    }
    return result;
  }

  factory PlanModel.fromMap(Map<String, dynamic> map) {
    return PlanModel(
      planName: map['planName'],
      planStatus: map['status'],
      planId: map['planId'],
      planAmount: map['planAmount'],
      merchantId: map['merchantId'],
      planDescription: map['planDescription'],
      dateCreated: map['createdAt'],
      totalRevenue: map['totalRevenueGenerated'],
      noOfPayment: map['totalCount'],
      planInterval: map['interval'],
    );

  }

  String toJson() => json.encode(toMap());

  factory PlanModel.fromJson(String source) => PlanModel.fromMap(json.decode(source));


}