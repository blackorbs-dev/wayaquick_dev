import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscriptions_model.dart';
import 'package:wayaquick/features/plan_subscriptions/views/subscription_details.dart';

import '../../../constants/dark_mode_helper.dart';

class Subscriptions extends StatefulWidget {
  const Subscriptions({super.key});

  @override
  SubscriptionsState createState() => SubscriptionsState();
}

class SubscriptionsState extends State {
  final PlanController _planController = Get.put(PlanController());

  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color.fromRGBO(130, 130, 130, 1),
          width: 0,
        ),
      );

  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _planController.getAllSubscriptions();
      _planController.newSubList.value = _planController.subscriptionList;
      _planController.newSubResponse.value = _planController.subResponse;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
              child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
                child: Container(
                  alignment: Alignment.center,
                  width: double.maxFinite,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
                          child: TextField(
                            onChanged: (value) {
                              _planController.searchSubscription(value);
                            },
                            decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 14,
                                ),
                                border: _border,
                                focusedBorder: _border,
                                enabledBorder: _border,
                                disabledBorder: _border,
                                suffixIcon: const Icon(Icons.search),
                                filled: true,
                                hintStyle: TextStyle(color: getAppColor(Colors.black)),
                                hintText: "Type in your Reference id",
                                fillColor: getAppColor(Colors.white70)),
                          )),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: Obx(() {
                  if (_planController.isListLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (_planController.errorMessage.isNotEmpty) {
                    return const Center(child: Text('An error occurred'));
                  } else if (_planController.newSubResponse.isEmpty) {
                    return Center(
                      child: Text(
                        'No Subscriptions yet',
                        style: TextStyle(color: getAppColor(Colors.black)),
                      ),
                    );
                  } else if (_planController.newSubResponse.isEmpty) {
                    return Center(
                      child: Text(
                        'No Records found',
                        style: TextStyle(color: getAppColor(Colors.black)),
                      ),
                    );
                  } else {
                    return Obx(
                      () => ListView.separated(
                        separatorBuilder: (context, index) {
                          return const Divider();
                        },
                        itemCount: _planController.newSubResponse.length,
                        itemBuilder: ((context, index) {
                          SubscriptionsModel model = _planController.newSubResponse[index];
                          return activityTiles(model);
                        }),
                      ),
                    );
                  }
                }),
              ),
            ],
          )),
        ],
      ),
    );
  }

  Widget activityTiles(SubscriptionsModel model) {
    return GestureDetector(
      onTap: () {
        Get.to(() => SubscriptionDetails(model: model));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -3),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          model.planId!,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(model.customerSubscriptionId!, style: const TextStyle(fontSize: 11)),
        trailing: Text(
          getStrDate(DateTime.parse(model.createdAt!), pattern: "yyyy-MM-dd") ?? '',
          style: _textStyle(fontsize: 10, color: AppColors.grayColor),
        ),
      ),
    );
  }

  TextStyle? _textStyle({double fontsize = 15, Color color = Colors.black}) {
    return Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color,
          fontSize: fontsize,
        );
  }

  DateTime getDate(String date) {
    return DateTime.fromMillisecondsSinceEpoch(int.parse(date));
  }
}
