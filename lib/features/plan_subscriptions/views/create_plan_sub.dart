// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/plans_model.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscriptions_model.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_new_plan.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_new_subscription.dart';
import 'package:wayaquick/features/plan_subscriptions/views/plan_details.dart';
import 'package:wayaquick/features/plan_subscriptions/views/subscription_details.dart';

import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class CreatePlanAndSubscription extends StatefulWidget {
  const CreatePlanAndSubscription({Key? key}) : super(key: key);

  @override
  State<CreatePlanAndSubscription> createState() => _CreatePlanAndSubscriptionState();
}

class _CreatePlanAndSubscriptionState extends State<CreatePlanAndSubscription> with TickerProviderStateMixin {
  OutlineInputBorder get _border => OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: kPrimaryColor,
          width: 0,
        ),
      );

  final PlanController _planController = Get.put(PlanController());

  @override
  void initState() {
    super.initState();
    _planController.getAllSubscriptions();
    // _planController.newSubList.value = _planController.subscriptionList;
    _planController.getAllPlans();
    //_planController.newPlanList.value = _planController.planList;
  }

  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Plans & Subscriptions'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
              context: context,
              builder: (_) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10.0))),
                    content: Builder(
                      builder: (context) {
                        // Get available height and width of the build area of this widget. Make a choice depending on the size.
                        var height = MediaQuery.of(context).size.height;
                        var width = MediaQuery.of(context).size.width;

                        return SizedBox(
                          height: height * 0.22,
                          width: width,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'CHOOSE LINK TYPE',
                                style: Get.theme.textTheme.headlineMedium
                                    ?.copyWith(color: getAppColor(Colors.black), fontSize: 12),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => CreateNewPlan());
                                },
                                child: Row(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: const [
                                        CustomSvg(assetName: oneTimeSvg),
                                      ],
                                    ),
                                    SizedBox(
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
                                          SizedBox(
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
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: Text('Choose'),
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
                              Divider(),
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => CreateNewSubscription());
                                },
                                child: Row(
                                  children: [
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: const [
                                        CustomSvg(assetName: recurringSvg),
                                      ],
                                    ),
                                    SizedBox(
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
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Text(
                                            'Customers can subscribe to your service with this link and be charge on recurring payment.',
                                            style: TextStyle(fontSize: 10, color: getAppColor(Colors.black)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          child: Text('Choose'),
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
                              Divider(),
                            ],
                          ),
                        );
                      },
                    ),
                  ));
        },
        child: Icon(
          Icons.add,
          size: 30,
          color: getAppColor(Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(color: getAppColor(Colors.white)),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: getAppColor(Colors.white),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  TabBar(
                    controller: tabController,
                    labelColor: getAppColor(Colors.black),
                    unselectedLabelColor: Colors.grey,
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabs: const [
                      Tab(text: 'Subscriptions'),
                      Tab(text: 'Plans'),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: getAppColor(Colors.white),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            offset: Offset(0, 0), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Subscriptions',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontSize: 20,
                                ),
                          ),
                          Container(
                            width: 30,
                            color: kPrimaryColor,
                            height: 3,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Expanded(
                            child: Obx(() {
                              if (_planController.isListLoading.value) {
                                return Center(child: CircularProgressIndicator());
                              } else if (_planController.errorMessage.isNotEmpty) {
                                return Center(child: Text('An error occurred'));
                              } else if (_planController.subscriptionList.isEmpty) {
                                return Center(
                                  child: Text(
                                    'No Transaction performed yet',
                                    style: TextStyle(color: getAppColor(Colors.black)),
                                  ),
                                );
                              } else if (_planController.newSubList.isEmpty) {
                                return Center(
                                  child: Text(
                                    'No Records found',
                                    style: TextStyle(color: getAppColor(Colors.black)),
                                  ),
                                );
                              } else {
                                return ListView.separated(
                                  separatorBuilder: (context, index) {
                                    return Divider();
                                  },
                                  itemCount: _planController.newSubList.length,
                                  itemBuilder: ((context, index) {
                                    return Container();
                                    // SubscriptionsModel _model = _planController.newSubList[index];
                                    // return activityTiles(_model);
                                  }),
                                );
                              }
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: getAppColor(Colors.white),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          offset: Offset(0, 0), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Plans',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontSize: 20,
                              ),
                        ),
                        Container(
                          width: 30,
                          color: kPrimaryColor,
                          height: 3,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          child: Obx(() {
                            if (_planController.isListLoading.value) {
                              return Center(child: CircularProgressIndicator());
                            } else if (_planController.errorMessage.isNotEmpty) {
                              return Center(child: Text('An error occurred'));
                            } else if (_planController.newPlanList.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Plans yet',
                                  style: TextStyle(color: getAppColor(Colors.black)),
                                ),
                              );
                            } else if (_planController.newPlanList.isEmpty) {
                              return Center(
                                child: Text(
                                  'No Records found',
                                  style: TextStyle(color: getAppColor(Colors.black)),
                                ),
                              );
                            } else {
                              return ListView.separated(
                                separatorBuilder: (context, index) {
                                  return Divider();
                                },
                                itemCount: _planController.planResponse.length,
                                itemBuilder: ((context, index) {
                                  PlansModel _model = _planController.planResponse[index];
                                  return activityTile(_model);
                                }),
                              );
                            }
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget activityTile(PlansModel model) {
    return GestureDetector(
      onTap: () {
        Get.to(() => PlanDetails(
              model: model,
            ));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: VisualDensity(vertical: -3),
        leading: Padding(
          padding: EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          model.planName!,
          style: _textStyle(),
        ),
        subtitle: Text(
          model.planName!,
          style: _textStyle(color: AppColors.grayColor),
        ),
        trailing: Text(
          '22-02-2022',
          style: _textStyle(fontsize: 12, color: AppColors.grayColor),
        ),
      ),
    );
  }

  Widget activityTiles(SubscriptionsModel _model) {
    return GestureDetector(
      onTap: () {
        Get.to(() => SubscriptionDetails(model: _model));
      },
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: VisualDensity(vertical: -3),
        leading: Padding(
          padding: EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          '',
          style: _textStyle(),
        ),
        subtitle: Text(_model.customerSubscriptionId!, style: _textStyle(color: AppColors.grayColor)),
        trailing: Text(
          '22-02-2022',
          style: _textStyle(fontsize: 12, color: AppColors.grayColor),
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
}
