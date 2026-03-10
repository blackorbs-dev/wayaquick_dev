import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'alert_info.dart';
import 'toast_card.dart';

class AlertService{
  static final AlertService _instance = AlertService._internal();
  AlertService._internal();

  factory AlertService() => _instance;

  OverlayEntry? _currentEntry;
  Timer? _timer;

  void show(
    BuildContext context, 
    AlertInfo alertInfo, 
    {
      int durationInMillis = 7000,
      bool rootOverlay = true // Set to true to ensure the alert persists across route changes
    }
    ){
    _clearCurrent();

    final overlay = Overlay.maybeOf(context, rootOverlay: rootOverlay);
    if(overlay != null) {
      _currentEntry = OverlayEntry(
          builder: (context) => ToastCard(
              message: alertInfo.message,
              type: alertInfo.type,
              durationInMillis: durationInMillis
          )
      );
      overlay.insert(_currentEntry!);
      _timer = Timer(
          Duration(milliseconds: durationInMillis),
              () {
            _clearCurrent();
          }
      );
    }
  }

  void _clearCurrent(){
    _currentEntry?.remove();
    _currentEntry = null;
    _timer?.cancel();
    _timer = null;
  }
}
