import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_new_plan.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_new_subscription.dart';
import 'package:wayaquick/features/plan_subscriptions/views/plans.dart';
import 'package:wayaquick/features/plan_subscriptions/views/subscriptions.dart';

import '../../../constants/dark_mode_helper.dart';

class PlanAndSubscription extends StatefulWidget with TerminalMixin {
  const PlanAndSubscription({super.key});

  @override
  State<PlanAndSubscription> createState() => _PlanSubscription();
}

class _PlanSubscription extends State<PlanAndSubscription> with TickerProviderStateMixin {
  final PlanController _planController = Get.put(PlanController());
  var selectedTab = '0'.obs;

  @override
  void initState() {
    super.initState();
    _planController.getAllPlans();
    _planController.newPlanList.value = _planController.planList;
    _planController.getAllSubscriptions();
    //_planController.newSubList.value = _planController.subscriptionList;
  }

  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Scaffold(
      // backgroundColor: Color(0xFFF2F2F2),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Plans & Subscriptions'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
              onPressed: () {
                if (selectedTab.value == "0") {
                  List<List<dynamic>> data = _planController.newSubResponse
                      .map((e) => [
                            e.createdAt,
                            e.customerSubscriptionId,
                            e.startDateAfterFirstPayment,
                            e.subscriptionPaymentDate,
                            e.subscriptionStartDate,
                            e.customerPaymentLink,
                            e.customerId,
                            e.status,
                          ])
                      .toList();
                  data.insert(0, [
                    "Created At",
                    "Customer Subscription ID",
                    "Start Date After First Payment",
                    "Subscription Payment Date",
                    "Subscription Start Date",
                    "Customer Payment Link",
                    "Customer ID",
                    "Status"
                  ]);
                  widget.exportToCsv(data, "subscription_list");
                } else {
                  List<List<dynamic>> data = _planController.newPlanResponse
                      .map((e) => [
                            e.planName,
                            e.planId,
                            e.merchantId,
                            e.totalCount,
                            e.createdAt,
                            e.currency,
                            e.totalRevenueGenerated,
                            e.interval,
                            e.status,
                          ])
                      .toList();
                  data.insert(0, [
                    "Plan Name",
                    "Plan ID",
                    "Merchant ID",
                    "Total Count",
                    "Created At",
                    "Currency",
                    "Total Revenue Generated",
                    "Interval",
                    "Status"
                  ]);
                  widget.exportToCsv(data, "plan_list");
                }
              },
              icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        ],
        elevation: 1,
      ),
      body: Column(
        children: [
          tabBarOption(tabController),
          const SizedBox(
            height: 10,
          ),
          GetBuilder<PlanController>(
              id: 'PlanSub',
              builder: (homeController) {
                return Expanded(
                  child: TabBarView(controller: tabController, children: const [Subscriptions(), Plans()]),
                );
              }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    content: Builder(
                      builder: (context) {
                        // Get available height and width of the build area of this widget. Make a choice depending on the size.
                        var height = MediaQuery.of(context).size.height;
                        var width = MediaQuery.of(context).size.width;

                        return SizedBox(
                          height: height * 0.28,
                          width: width,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'CHOOSE LINK TYPE',
                                style: Get.theme.textTheme.headlineMedium
                                    ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const CreateNewPlan());
                                },
                                child: Row(
                                  children: [
                                    const Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        CustomSvg(assetName: oneTimeSvg),
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Create New Plan',
                                            style: Get.theme.textTheme.headlineMedium
                                                ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            'With One-time payment link, your customer will pay you on a single charge ',
                                            style: TextStyle(fontSize: 10, color: getAppColor(Colors.black)),

                                            // textAlign: TextAlign.justify,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: const Text('Choose'),
                                          decoration: BoxDecoration(
                                            color: kPrimaryColor,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const CreateNewSubscription());
                                },
                                child: Row(
                                  children: [
                                    const Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        CustomSvg(assetName: recurringSvg),
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Subscription Payment Link',
                                            style: Get.theme.textTheme.headlineMedium
                                                ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                                          ),
                                          const SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            'Customers can subscribe to your service with this link and be charge on recurring payment.',
                                            style: TextStyle(fontSize: 10, color: getAppColor(Colors.black)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: const Text('Choose'),
                                          decoration: BoxDecoration(
                                            color: kPrimaryColor,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // Divider(),
                            ],
                          ),
                        );
                      },
                    ),
                  ));
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: Icon(Icons.add, color: getAppColor(Colors.white)),
      ),
    );
  }

  Widget tabBarOption(TabController tabController) {
    return TabBar(
        onTap: (value) {
          selectedTab.value = value.toString();
        },
        controller: tabController,
        labelColor: kPrimaryColor,
        unselectedLabelColor: Colors.grey,
        indicatorColor: Colors.red,
        tabs: const [
          Tab(
            child: Text(
              'Subscriptions',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          Tab(
            child: Text(
              'Plans',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ]);
  }
}
