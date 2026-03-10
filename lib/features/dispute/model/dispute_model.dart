import 'dart:convert';

class DisputeModel {
  // Customer info
  String? customerEmail;
  String? customerName;
  String? customerId;
  String? customerPhoneNumber;

  // Dispute / complaint info
  String? disputeType;
  String? disputeStatus;
  String? disputeResolutionStatus;

  // IDs
  String? merchantDisputeId;
  String? merchantComplaintId;
  String? referenceId;
  String? trackingNumber;

  // Merchant info (new complaint API)
  String? merchantName;
  String? merchantEmail;

  // Details / reason
  String? reasonForDispute; // fallback for old API
  String? reasonForDisputeInDetails; // new complaint API

  // Amounts
  int? transactionAmount;
  double? disputeAmount;
  double? transactionCharge;

  // Dates
  String? dateCreated;
  String? merchantDueDate;

  // Misc
  int? createdBy;
  String? count;
  dynamic attachment;
  String? files; // for new complaint API

  DisputeModel({
    this.customerEmail,
    this.customerName,
    this.customerId,
    this.customerPhoneNumber,
    this.disputeType,
    this.disputeStatus,
    this.disputeResolutionStatus,
    this.merchantDisputeId,
    this.merchantComplaintId,
    this.referenceId,
    this.trackingNumber,
    this.merchantName,
    this.merchantEmail,
    this.reasonForDispute,
    this.reasonForDisputeInDetails,
    this.transactionAmount,
    this.disputeAmount,
    this.transactionCharge,
    this.dateCreated,
    this.merchantDueDate,
    this.createdBy,
    this.count,
    this.attachment,
    this.files,
  });

  // Convert model to Map
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    if (customerEmail != null) result['customerEmail'] = customerEmail;
    if (customerName != null) result['customerName'] = customerName;
    if (customerId != null) result['customerId'] = customerId;
    if (customerPhoneNumber != null) result['customerPhoneNumber'] = customerPhoneNumber;

    if (disputeType != null) result['disputeType'] = disputeType;
    if (disputeStatus != null) result['disputeStatus'] = disputeStatus;
    if (disputeResolutionStatus != null) result['disputeResolutionStatus'] = disputeResolutionStatus;

    if (merchantDisputeId != null) result['merchantCustomerDisputeId'] = merchantDisputeId;
    if (merchantComplaintId != null) result['merchantComplaintId'] = merchantComplaintId;
    if (referenceId != null) result['referenceId'] = referenceId;
    if (trackingNumber != null) result['trackingNumber'] = trackingNumber;

    if (merchantName != null) result['merchantName'] = merchantName;
    if (merchantEmail != null) result['merchantEmail'] = merchantEmail;

    if (reasonForDispute != null) result['reasonForDisputeInDetails'] = reasonForDispute;
    if (reasonForDisputeInDetails != null) result['reasonForDisputeInDetails'] = reasonForDisputeInDetails;

    if (transactionAmount != null) result['transactionAmount'] = transactionAmount;
    if (disputeAmount != null) result['disputeAmount'] = disputeAmount;
    if (transactionCharge != null) result['transactionCharge'] = transactionCharge;

    if (dateCreated != null) result['dateCreated'] = dateCreated;
    if (merchantDueDate != null) result['merchantResponseDueDate'] = merchantDueDate;

    if (createdBy != null) result['createdBy'] = createdBy;
    if (count != null) result['count'] = count;
    if (attachment != null) result['attachment'] = attachment;
    if (files != null) result['files'] = files;

    return result;
  }

  // From Map: supports both old and new API
  factory DisputeModel.fromMap(Map<String, dynamic> map) {
    return DisputeModel(
      customerEmail: map['customerEmail'],
      customerName: map['customerName'],
      customerId: map['customerId'],
      customerPhoneNumber: map['customerPhoneNumber'],

      disputeType: map['disputeType'],
      disputeStatus: map['disputeStatus'],
      disputeResolutionStatus: map['disputeResolutionStatus'] ?? map['disputeStatus'],

      merchantDisputeId: map['merchantCustomerDisputeId'] ?? map['merchantComplaintId'],
      merchantComplaintId: map['merchantComplaintId'],
      referenceId: map['referenceId'],
      trackingNumber: map['trackingNumber'],

      merchantName: map['merchantName'],
      merchantEmail: map['merchantEmail'],

      reasonForDispute: map['reasonForDisputeInDetails'],
      reasonForDisputeInDetails: map['reasonForDisputeInDetails'],

      transactionAmount: map['transactionAmount']?.toInt() ?? map['disputeAmount']?.toInt(),
      disputeAmount: map['disputeAmount'] != null ? (map['disputeAmount'] as num).toDouble() : null,
      transactionCharge: map['transactionCharge'] != null ? (map['transactionCharge'] as num).toDouble() : null,

      dateCreated: map['dateCreated'],
      merchantDueDate: map['merchantResponseDueDate'],

      createdBy: map['createdBy'],
      count: map['count'],
      attachment: map['attachment'],
      files: map['files'],
    );
  }

  String toJson() => json.encode(toMap());

  factory DisputeModel.fromJson(String source) => DisputeModel.fromMap(json.decode(source));
}
