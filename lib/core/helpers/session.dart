import 'package:async/async.dart';

class SessionTimeout {
  static RestartableTimer? _timer;
  static bool auth = false;

  static monitorSession({Function? logout, Duration? duration}) {
    print('session timer started');
    if (_timer != null) _timer!.cancel();
    auth = true;
    _timer = RestartableTimer(duration ?? const Duration(minutes: 8), () {
      _timer!.cancel();
      SessionTimeout.auth = false;
      if (logout != null) logout();
    });
  }

  static resetSession() {
    if (_timer != null && SessionTimeout.auth == true) {
      _timer!.reset();
      print('timer restarted');
    } else {
      print('timer not reset o');
    }
  }
}
