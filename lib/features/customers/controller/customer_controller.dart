import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/network/app_exception.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/customers/model/customer_model.dart';
import 'package:wayaquick/features/customers/services/customer_services.dart';
import 'package:wayaquick/features/customers/views/customer_success.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';

class CustomerController extends GetxController with BaseController {
  final introdata = GetStorage();
  final CustomerService _customerService = CustomerService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var customerList = <CustomerModel>[].obs;
  var newCustomerList = <CustomerModel>[].obs;
  var isCreateCustomerLoading = false.obs;
  var transList = <TransactionModel>[].obs;
  var newList = <TransactionModel>[].obs;
  var emptyMessage = 'No Customer record available'.obs;

  void getAllCustomers() {
    isListLoading(true);
    _customerService.getAllCustomers().then((value) {
      print(value['data']['content']);
      var trans = List<CustomerModel>.from((value['data']['content']).map((x) => CustomerModel.fromMap(x)));
      customerList.value = trans;

      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void searchCustomer(String value) {
    if (value.isEmpty) {
      newCustomerList.value = customerList;
    } else {
      newCustomerList.value = customerList
          .where((element) =>
              element.fullName.toLowerCase().contains(value.toLowerCase().toString()) ||
              element.customerId!.toLowerCase().contains(value.toLowerCase()) ||
              element.customerEmail!.toLowerCase().contains(value.toString().toLowerCase()))
          .toList();
    }
  }

  void avoidCustomer(
    String customerId,
    bool avoid,
  ) async {
    isCreateCustomerLoading(true);
    _customerService.avoidCustomer(customerId, avoid).then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        // Get.to(() => const CustomerCreatedSuccessfully());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  void createNewCustomer(String firstName, String lastName, String emailAddress, String phoneNumber) async {
    isCreateCustomerLoading(true);
    _customerService.createNewCustomer(firstName, lastName, emailAddress, phoneNumber).then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        Get.to(() => const CustomerCreatedSuccessfully());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  void getAllTransaction() {
    try {
      isListLoading(true);
      _customerService.getAllTransactions().then((value) {
        var trans = List<TransactionModel>.from((value['data']).map((x) => TransactionModel.fromMap(x)));
        transList.value = trans;
        print(transList.length);
        isListLoading(false);
      }).catchError((error) {
        isListLoading(false);
        handleError(error);
      });
    } catch (error) {
      handleError(error);
    }
  }

  void getAllCustomerTransactions() {
    try {
      isListLoading(true);
      String? customerId = introdata.read('customerId');
      _customerService.getAllCustomerTransactions(customerId!).then((value) {
        print(value['data']['content']);
        var trans = List<TransactionModel>.from((value['data']['content']).map((x) => TransactionModel.fromMap(x)));
        transList.value = trans;
        print(transList.length);
        isListLoading(false);
      }).catchError((error) {
        isListLoading(false);
        handleError(error);
      });
    } catch (error) {
      handleError(error);
    }
  }
}
