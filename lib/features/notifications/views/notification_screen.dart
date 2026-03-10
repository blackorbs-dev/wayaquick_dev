import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/widgets/error_widget.dart';
import 'package:wayaquick/features/notifications/controller/notification_controller.dart';

import '../../../constants/dark_mode_helper.dart';
import 'notification_details.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final _controller = Get.find<NotificationControllerWayaQuick>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _refreshIndicatorKey.currentState?.show();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Notifications'),
        foregroundColor: getAppColor(Colors.white),
        elevation: 1,
        backgroundColor: primaryColor,
      ),
      body: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: RefreshIndicator(
                displacement: 10,
                onRefresh: () async {
                  return _controller.getAllNotifications();
                },
                key: _refreshIndicatorKey,
                child: notificationList(),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget notificationList() {
    if (_controller.isLoading.value) {
      return const Center(child: Text('Loading....'));
    } else if (_controller.errorMessage.value.isNotEmpty) {
      return errorWidget();
    } else if (_controller.notificationList.isEmpty) {
      return emptyListWidget();
    } else {
      return ListView.builder(
          itemCount: _controller.notificationList.length,
          itemBuilder: (context, index) {
            var model = _controller.notificationList[index];
            return Padding(
              padding: EdgeInsets.only(left: Get.width * 0.025, right: Get.width * 0.025, top: 10.h),
              child: GestureDetector(
                onTap: () {
                  Get.to(() => NotificationDetails(
                        model: model,
                      ));
                },
                child: Container(
                  height: 100.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: getAppColor(Colors.grey).withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3), // changes position of shadow
                      ),
                    ],
                    border: Border.all(color: getAppColor(AppColors.background), width: 1),
                    color: getAppColor(AppColors.background),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  margin: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      const CustomSvg(
                        assetName: smallNotificationBell,
                      ),
                      SizedBox(
                        width: 10.h,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              model.content!.toString(),
                              maxLines: 4,
                              style: const TextStyle(fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.justify,
                            ),
                            SizedBox(
                              height: 25.h,
                            ),
                            Text(
                              getStrDate(DateTime.parse(model.dateSent!), pattern: "yMMMMEEEEd") ?? '',
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 10.h,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const SizedBox(
                            height: 2,
                          ),
                          TextButton(onPressed: () {}, child: const Text('Seen')),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
    }
  }

  Widget loader() => const Center(child: CircularProgressIndicator());

  Widget emptyListWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      // crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        const Center(child: CustomSvg(assetName: bigNotificationBell)),
        SizedBox(
          height: 15.h,
        ),
        const Text(
          'No Notifications yet!',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        SizedBox(
          height: 10.h,
        ),
        const Text('Any new notification will appear here'),
      ],
    );
  }

  Widget errorWidget() {
    return WayaErrorWidget(
        onRetry: () {
          _refreshIndicatorKey.currentState?.show();
        },
        message: 'You have no notifications yet');
  }
}
