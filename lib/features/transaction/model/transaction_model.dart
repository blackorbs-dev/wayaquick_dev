import 'dart:convert';

class TransactionModel {

  String? refNo;
    String? customerName;
    String? customerEmail;
    String? customerPhone;
    int? amount;
    double? fee;
    String? merchantId;
    String? customerIpAddress;
    String? customerId;
    String? rcreTime;
    String? vendorDate;
    String? tranDate;
    String? status;
    String? channel;
    String? merchantName;
  TransactionModel({
    this.refNo,
    this.customerName,
    this.customerEmail,
    this.customerPhone,
    this.amount,
    this.fee,
    this.merchantId,
    this.customerIpAddress,
    this.customerId,
    this.rcreTime,
    this.vendorDate,
    this.tranDate,
    this.status,
    this.channel,
    this.merchantName,
  });

 


  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
  
    if(refNo != null){
      result.addAll({'refNo': refNo});
    }
    if(customerName != null){
      result.addAll({'customerName': customerName});
    }
    if(customerEmail != null){
      result.addAll({'customerEmail': customerEmail});
    }
    if(customerPhone != null){
      result.addAll({'customerPhone': customerPhone});
    }
    if(amount != null){
      result.addAll({'amount': amount});
    }
    if(fee != null){
      result.addAll({'fee': fee});
    }
    if(merchantId != null){
      result.addAll({'merchantId': merchantId});
    }
    if(customerIpAddress != null){
      result.addAll({'customerIpAddress': customerIpAddress});
    }
    if(customerId != null){
      result.addAll({'customerId': customerId});
    }
    if(rcreTime != null){
      result.addAll({'rcreTime': rcreTime});
    }
    if(vendorDate != null){
      result.addAll({'vendorDate': vendorDate});
    }
    if(tranDate != null){
      result.addAll({'tranDate': tranDate});
    }
    if(status != null){
      result.addAll({'status': status});
    }
    if(channel != null){
      result.addAll({'channel': channel});
    }
    if(merchantName != null){
      result.addAll({'merchantName': merchantName});
    }
  
    return result;
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      refNo: map['refNo'],
      customerName: map['customerName'],
      customerEmail: map['customerEmail'],
      customerPhone: map['customerPhone'],
      amount: map['amount']?.toInt(),
      fee: map['fee']?.toDouble(),
      merchantId: map['merchantId'],
      customerIpAddress: map['customerIpAddress'],
      customerId: map['customerId'],
      rcreTime: map['rcreTime'],
      vendorDate: map['vendorDate'],
      tranDate: map['tranDate'],
      status: map['status'],
      channel: map['channel'],
      merchantName: map['merchantName'],
    );
  }

  String toJson() => json.encode(toMap());

  factory TransactionModel.fromJson(String source) => TransactionModel.fromMap(json.decode(source));
}
