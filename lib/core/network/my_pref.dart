import 'package:get_storage/get_storage.dart';

class MyPref  {
  static GetStorage box() {
    return GetStorage('MyPref');
  }
  //static final box = () => GetStorage('MyPref');
  static final currentApp = ReadWriteValue('wayaquick_current_app', "wayaquick", box);
  static final anotherApp = ReadWriteValue('wayaquick_another_app', false, box);

  static final notificationCount = ReadWriteValue('wayaquick_notification_count', 0, box);
  static final darkMode = ReadWriteValue('wayaquick_dark_mode', false, box);

  static final uniqueID = ReadWriteValue('wayaquick_unique_device_id', '', box);
  static final fcmID = ReadWriteValue('wayaquick_fcm_id', '', box);

  static Future<void> clearBoxes() async {
    await box().erase();
  }
}

