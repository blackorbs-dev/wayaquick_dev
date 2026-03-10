import 'package:get_storage/get_storage.dart';
import '../../../core/network/base_client.dart';

class PaymentLinkService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Map<String, String> get headers =>
      {
        "Content-Type": "application/json",
      };

  // final String _url = 'https://services.wayapay.ng';

  Future<dynamic> getAllPayment() async {
    print('Fetching payment links..');
    return await baseClient.get(
      url,
      '/wayapay-identity-manager/api/v1/webpos/payment-link/filter-search?size=100&order=DESC',
    );
  }


  Future<dynamic> createOneTimePayment(paymentLinkName, description,
      redirectLink, successMessage, payableAmount, customURL, phoneNumber) async {
    try {
      var map = <String, dynamic>{};
      map['paymentLinkName'] = paymentLinkName;
      map['description'] = description;
      map['successMessage'] = successMessage;
      map['redirectLink'] = redirectLink;
      map['payableAmount'] = payableAmount;
      map['customURL'] = customURL;
      map['phoneNumber'] = phoneNumber;
      map['paymentLinkType'] = "CUSTOMER_SUBSCRIPTION_PAYMENT_LINK";
      map['otherDetailsJSON'] = "{\"otherDetailsJSON\":\"\"}";

      return await baseClient.post(
          url, '/wayapay-identity-manager/api/v1/webpos/payment-link', map);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> createRecurrentPayment(paymentLinkName, description,
      redirectLink, successMessage, payableAmount, customURL, phoneNumber, totalCount, chargeInterval) async {
    try {
      var map = <String, dynamic>{};
      map['paymentLinkName'] = paymentLinkName;
      map['description'] = description;
      map['successMessage'] = successMessage;
      map['redirectLink'] = redirectLink;
      map['payableAmount'] = payableAmount;
      map['customURL'] = customURL;
      map['phoneNumber'] = phoneNumber;
      map['paymentLinkType'] = "SUBSCRIPTION_PAYMENT_LINK";
      map['otherDetailsJSON'] = "{\"otherDetailsJSON\":\"\"}";
      map['totalCount'] = totalCount;
      map['chargeInterval'] = chargeInterval;

      return await baseClient.post(
          url, '/wayapay-identity-manager/api/v1/webpos/payment-link', map);
    } catch (error) {
      return Future.error(error);
    }
  }
}