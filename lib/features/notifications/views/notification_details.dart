import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/notifications/model/notification_model';

import '../../../constants/dark_mode_helper.dart';

class NotificationDetails extends StatelessWidget {
  const NotificationDetails({super.key, required this.model});
  final NotificationModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification details'),
        foregroundColor: getAppColor(Colors.white),
        elevation: 1,
        backgroundColor: kPrimaryColor,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Card(
              child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        model.category ?? 'Notification',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        getStrDate(DateTime.parse(model.dateSent!), pattern: "yMMMMEEEEd") ?? '',
                      ),
                      SizedBox(height: 15.h),
                      Text(model.content!),
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
}
