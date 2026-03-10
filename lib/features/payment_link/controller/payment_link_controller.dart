import 'package:get/get.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/payment_link/model/payment_link_model.dart';
import 'package:wayaquick/features/payment_link/services/payment_link_services.dart';
import 'package:wayaquick/features/payment_link/views/payment_link_successful.dart';

import '../../../core/network/app_exception.dart';

class PaymentLinkController extends GetxController with BaseController {
  final PaymentLinkService _paymentLinkService = PaymentLinkService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var paymentLinkList = <PaymentLinkModel>[].obs;
  var newPaymentList = <PaymentLinkModel>[].obs;
  var isCreateOneTimeLinkLoading = false.obs;
  var emptyMessage = 'No Payment Link Record Available'.obs;

  void createOneTimePaymentLink(String paymentLinkName, String description, String redirectLink, String successMessage,
      String payableAmount, String customURL, String phoneNumber) async {
    isCreateOneTimeLinkLoading(true);
    _paymentLinkService
        .createOneTimePayment(
            paymentLinkName, description, redirectLink, successMessage, payableAmount, customURL, phoneNumber)
        .then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        Get.to(() => PaymentLinkSuccessful(
              shortPaymentLink: value['data']['shortUrl'].toString(),
            ));
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      handleError(e);
    });
  }

  void createRecurringPaymentLink(
      String paymentLinkName,
      String description,
      String redirectLink,
      String successMessage,
      String payableAmount,
      String customURL,
      String phoneNumber,
      String totalCount,
      String chargeInterval) async {
    isCreateOneTimeLinkLoading(true);
    _paymentLinkService
        .createRecurrentPayment(paymentLinkName, description, redirectLink, successMessage, payableAmount, customURL,
            phoneNumber, totalCount, chargeInterval)
        .then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        Get.to(() => PaymentLinkSuccessful(
              shortPaymentLink: value['data']['shortUrl'].toString(),
            ));
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);
      handleError(e);
    });
  }

  void getAllPayment() {
    isListLoading(true);
    _paymentLinkService.getAllPayment().then((value) {
      print(value['data']['content']);
      var trans = List<PaymentLinkModel>.from((value['data']['content']).map((x) => PaymentLinkModel.fromMap(x)));
      paymentLinkList.value = trans;
      print(paymentLinkList.length);
      print('payment list');
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }
}
