import 'package:get_storage/get_storage.dart';
import '../../../core/network/base_client.dart';

class PlanService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Future<dynamic> getAllPlans() async {
    return await baseClient.get(
      url,
      '/wayapay-identity-manager/api/v1/webpos/plan/filter-search?size=1000&order=DESC',
    );
  }

  Future<dynamic> createNewPlan(String planName, String planDescription,
      String planAmount, String interval, String totalCount) async {
    try {
      var map = <String, dynamic>{};
      map['planName'] = planName;
      map['planDescription'] = planDescription;
      map['planAmount'] = planAmount;
      map['totalCount'] = totalCount;
      map['interval'] = interval;
      map['currency'] = "NGN";
      return await baseClient.post(
          url, '/wayapay-identity-manager/api/v1/webpos/plan', map);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> createSubscription(
    bool applyDateAfterFirstPayment,
    String customerId,
    bool linkCanExpire,
    String linkExpirationDate,
    bool notifyCustomer,
    String planId,
    String note,
    String startDateAfterFirstPayment,
    int totalCount,
  ) async {
    try {
      var map = <String, dynamic>{};
      map['applyDateAfterFirstPayment'] = applyDateAfterFirstPayment;
      map['customerId'] = customerId;
      map['linkCanExpire'] = linkCanExpire;
      map['linkExpirationDate'] = linkExpirationDate;
      map['notifyCustomer'] = notifyCustomer;
      map['planId'] = planId;
      map['note'] = note;
      map['startDateAfterFirstPayment'] = startDateAfterFirstPayment;
      map['totalCount'] = totalCount;
      return await baseClient.post(url,
          '/wayapay-identity-manager/api/v1/webpos/customer-subscription', map);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> deletePlan({required planId}) async {
    try {
      return await baseClient.delete(
          url, '/wayapay-identity-manager/api/v1/webpos/plan/$planId', {});
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> getAllSubscriptions() async {
    return await baseClient.get(
      url,
      '/wayapay-identity-manager/api/v1/webpos/customer-subscription/filter-search?size=1000&order=DESC',
    );
  }

  Future<dynamic> getSubscriptionCustomer(
      String customerId, String merchantId) async {
    return await baseClient.get(
      url,
      '/wayapay-identity-manager/api/v1/webpos/customer-subscription/subscription/$customerId?merchantId=$merchantId',
    );
  }
}
