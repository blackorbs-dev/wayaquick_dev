import 'package:get/get.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscription_model.dart';
import 'package:wayaquick/features/plan_subscriptions/services/plan_service.dart';

class SubscriptionController extends GetxController with BaseController {
  final PlanService _planService = PlanService();

  var isLoading = false.obs;
  var isListLoading = false.obs;
  var errorMessage = ''.obs;
  var subscriptionList = <SubscriptionModel>[].obs;
  var newSubList = <SubscriptionModel>[].obs;
  var emptyMessage = 'No record available'.obs;

  void getAllSubscriptions() {
    isListLoading(true);
    _planService.getAllSubscriptions().then((value) {
      print(value['data']['content']);
      var trans = List<SubscriptionModel>.from((value['data']['content']).map((x) => SubscriptionModel.fromMap(x)));
      subscriptionList.value = trans;
      print(subscriptionList.length);
      print('here');
      isListLoading(false);
    }).catchError((error) {
      isListLoading(false);
      handleError(error);
    });
  }
}
