import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/network/base_client.dart';

class CustomerService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Map<String, String> get headers => {
        "Content-Type": "application/json",
        //'authorization': token
      };


  Future<dynamic> getAllCustomers() async {
    print('Fetching Customers..');
    return await baseClient.get(
        url, '/wayapay-identity-manager/api/v1/webpos/customer/filter-search?size=1000&order=ASC');
  }

  Future<dynamic> createNewCustomer(String firstName, String lastName, String emailAddress, String phoneNumber) async {
    try {
      var map = <String, dynamic>{};
      map['firstName'] = firstName;
      map['lastName'] = lastName;
      map['email'] = emailAddress;
      map['phoneNumber'] = phoneNumber;
      return await baseClient.post(url, '/wayapay-identity-manager/api/v1/webpos/customer', map);
    } catch (error) {
      return Future.error(error);
    }
  }

  Future<dynamic> avoidCustomer(String customerId, bool avoid) async {
    try {
      var map = <String, dynamic>{};
      map['avoid'] = avoid;

      // return await baseClient.post(url, '//wayapay-identity-manager/api/v1/webpos/customer/toggle-avoid/CUS_9j9VE17363250049889XFZJ?avoid=true', map);
      return await baseClient.patch(
          url, '//wayapay-identity-manager/api/v1/webpos/customer/toggle-avoid/$customerId?avoid=$avoid', map);
    } catch (error) {
      print(error);
      return Future.error(error);
    }
  }

  Future<dynamic> getAllCustomerTransactions(String customerId) async {
    //var customerId = LocalStorage.getCustomerId();
    print('fetching customer transactions alone');
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/transactions/$customerId',
    );
  }

  Future<dynamic> getAllTransactions() async {
    var merchantId = LocalStorage.getMerchantId();
    print('I got here');
    return await baseClient.get(
      url,
      '/payment-gateway/api/v1/report/query/$merchantId',
    );
  }
}
