import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/network/base_client.dart';

class NotificationService {
  final introdata = GetStorage();

  BaseClient baseClient = BaseClient();

  Future<dynamic> getAllNotifications(String userId) async {
    try {
      return await baseClient.get(
        url,
        '/wayapay-notification-api/in-app-notifications/$userId?page=0',
      );
    } catch (error) {
      return Future.error(error);
    }
  }
}
