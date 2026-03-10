// ignore_for_file: avoid_print
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/plan_model.dart';
import 'package:wayaquick/features/plan_subscriptions/model/plans_model.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subcription_customer_model.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscription_model.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscriptions_model.dart';
import 'package:wayaquick/features/plan_subscriptions/services/plan_service.dart';
import 'package:wayaquick/features/plan_subscriptions/views/plan_success.dart';
import 'package:wayaquick/features/plan_subscriptions/views/subcription_success.dart';

import '../../../core/network/app_exception.dart';

class PlanController extends GetxController with BaseController {
  final Rx<PlansModel> _plansModel = PlansModel().obs;
  final Rx<SubscriptionCustomer> singleSubscriptionCustomer = SubscriptionCustomer().obs;

  final PlanService _planService = PlanService();
  final introdata = GetStorage();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var planList = <PlanModel>[].obs;
  var newPlanList = <PlanModel>[].obs;
  var isCreatePlanLoading = false.obs;
  var subscriptionList = <SubscriptionModel>[].obs;
  var newSubList = <SubscriptionModel>[].obs;
  var emptyMessage = 'No record available'.obs;

  var planDetails = <PlanModel>[].obs;

  List<PlanModel> listOfPlans = [];

  final subResponse = <SubscriptionsModel>[].obs;

  final newSubResponse = <SubscriptionsModel>[].obs;

  final planResponse = <PlansModel>[].obs;
  final newPlanResponse = <PlansModel>[].obs;

  PlansModel get plans {
    return _plansModel.value;
  }

  void getAllPlans() {
    isListLoading(true);
    _planService.getAllPlans().then((value) {
      print(value['data']['content']);
      var plans = PlansModel.listFromJson(value['data']['content']);
      print(plans.length);
      planResponse.value = plans;
      listOfPlans = plans.cast<PlanModel>();
      isListLoading(false);
      update(['PlanSub']);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void createPlan(String planName, String planDescription, String planAmount, String interval, String totalCount) {
    isCreatePlanLoading(true);
    _planService.createNewPlan(planName, planDescription, planAmount, interval, totalCount).then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        Get.to(() => const PlanSuccessful());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  void createSubscription(
    bool applyDateAfterFirstPayment,
    String customerId,
    bool linkCanExpire,
    String linkExpirationDate,
    bool notifyCustomer,
    String planId,
    String note,
    String startDateAfterFirstPayment,
    int totalCount,
  ) {
    isCreatePlanLoading(true);
    _planService
        .createSubscription(
      applyDateAfterFirstPayment,
      customerId,
      linkCanExpire,
      linkExpirationDate,
      notifyCustomer,
      planId,
      note,
      startDateAfterFirstPayment,
      totalCount,
    )
        .then((value) {
      if (value['code'] == "00") {
        isLoading(false);
        Get.to(() => const SubscriptionSuccessful());
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
      isLoading(false);
    }).catchError((e) {
      isLoading(false);

      handleError(e);
    });
  }

  deletePlan({required planId}) {
    isLoading(true);
    errorMessage.value = '';
    _planService.deletePlan(planId: planId).then((value) {
      if (value['message'] == "request was successful") {
        print(value);
        //planDetails.removeAt(index);
        isLoading(false);
        //showSnackBar(content: "Plan successfully deleted");
        Get.to(() => const PlanSuccessful());
        update(['PlanSub']);
      } else {
        throw FetchDataException(value["message"] ?? "An error occurred", "");
      }
    }).catchError((e) {
      isLoading(false);
    });
  }

  void getAllSubscriptions() {
    isListLoading(true);
    _planService.getAllSubscriptions().then((value) {
      print(value['data']['content']);
      var subscriptions = SubscriptionsModel.listFromJson(value['data']['content']);
      print(subscriptions.length);
      subResponse.value = subscriptions;
      print(subscriptionList.length);
      isListLoading(false);
      update(['PlanSub']);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void getSubscriptionCustomer(String customerId) {
    // isListLoading(true);
    String merchantId = introdata.read('merchantId');
    _planService.getSubscriptionCustomer(customerId, merchantId).then((value) {
      print(value);
      var subscription = SubscriptionCustomer.fromJson(value);

      singleSubscriptionCustomer.value = subscription;

      isListLoading(false);
      update(['PlanSub']);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }

  void searchSubscription(String value) {
    if (value.isEmpty) {
      newSubResponse.value = subResponse;
    } else {
      newSubResponse.value = subResponse
          .where((element) =>
              element.planId!.toLowerCase().contains(value.toLowerCase().toString()) ||
              element.merchantId!.toLowerCase().contains(value.toString().toLowerCase()))
          .toList();
    }
  }

  void searchPlan(String value) {
    if (value.isEmpty) {
      newPlanResponse.value = planResponse;
    } else {
      newPlanResponse.value = planResponse
          .where((element) =>
              element.planId!.toLowerCase().contains(value.toLowerCase().toString()) ||
              element.planName!.toLowerCase().contains(value.toString().toLowerCase()))
          .toList();
    }
  }
}
