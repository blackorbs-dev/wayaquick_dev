import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/features/notifications/model/notification_model';
import 'package:wayaquick/features/notifications/services/notification_service.dart';

class NotificationControllerWayaQuick extends GetxController with BaseController {
  final NotificationService _notificationService = NotificationService();
  final introdata = GetStorage();
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  List<NotificationModel> notificationList = [];
  var notificationListModel = <NotificationModel>[].obs;

  Future<void> getAllNotifications() async {
    errorMessage.value = '';
    String? userId = introdata.read('userId');
    notificationList.isEmpty ? isLoading(true) : isLoading(false);
    try {
      isLoading(true);
      var value = await _notificationService.getAllNotifications(userId!);
      if (value['status']) {
        //parse into model
        var trans =
            List<NotificationModel>.from((value['data']['notifications']).map((x) => NotificationModel.fromMap(x)));
        notificationList = trans;
        print(notificationList.length);
        notificationListModel.value = trans;
        isLoading(false);
      }
    } catch (e) {
      // handleError(e);
      isLoading(false);
      errorMessage.value = handleErrorMessage(e);
    }
  }
}
