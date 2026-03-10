// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/subscriptions_model.dart';

import '../../../constants/dark_mode_helper.dart';

class SubscriptionDetails extends StatefulWidget with TerminalMixin {
  const SubscriptionDetails({Key? key, required this.model}) : super(key: key);

  final SubscriptionsModel model;

  @override
  State<SubscriptionDetails> createState() => _SubscriptionDetailsState();
}

class _SubscriptionDetailsState extends State<SubscriptionDetails> {
  final PlanController _planController = Get.put(PlanController());

  @override
  void initState() {
    // TODO: implement initState
    _planController.getSubscriptionCustomer(widget.model.customerSubscriptionId!);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Subscription Details 2'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        actions: [
          IconButton(
              onPressed: () {
                List<List<dynamic>> data = [
                  ["Subscription Id", widget.model.customerSubscriptionId!],
                  [
                    "Customer Name",
                    "${_planController.singleSubscriptionCustomer.value.data?[0].firstName} ${_planController.singleSubscriptionCustomer.value.data?[0].lastName}"
                  ],
                  ["Customer Email", _planController.singleSubscriptionCustomer.value.data?[0].email],
                  ["Customer Card", '**********4144'],
                  ["Plan Code", widget.model.planId!],
                  ["Status", widget.model.status!],
                  ["Amount", "NGN ${widget.model.totalChargeCount!.toString()}"],
                  ["Subscription Code", widget.model.customerSubscriptionId!],
                  [
                    "Next Charge Date",
                    getStrDate(DateTime.parse(widget.model.startDateAfterFirstPayment!), pattern: "yMMMMEEEEd") ?? ''
                  ],
                ];

                widget.exportToCsv(data, widget.model.customerSubscriptionId ?? "subcription_details");
              },
              icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        ],
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          // Container(
          //   padding: EdgeInsets.all(10),
          //   decoration: BoxDecoration(
          //     color: getAppColor(Colors.white),
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.grey.withOpacity(0.2),
          //         spreadRadius: 1,
          //         blurRadius: 4,
          //         offset: const Offset(0, 0), // changes position of shadow
          //       ),
          //     ],
          //   ),
          Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(
                  'SubscriptionId -${widget.model.customerSubscriptionId!}',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 10),
                ),
              ]),
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: getAppColor(Colors.white),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Obx(
                      () => Column(
                        children: [
                          subscriptionDetails(
                              title: 'Customer Name',
                              value:
                                  "${_planController.singleSubscriptionCustomer.value.data?[0].firstName} ${_planController.singleSubscriptionCustomer.value.data?[0].lastName}"),
                          Divider(),
                          subscriptionDetails(
                              title: 'Customer Email',
                              value: "${_planController.singleSubscriptionCustomer.value.data?[0].email}"),
                          Divider(),
                          subscriptionDetails(title: 'Customer Card', value: '**********4144'),
                          Divider(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: getAppColor(Colors.white),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: const Offset(0, 2), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      subscriptionDetails(title: 'Plan Code', value: widget.model.planId!),
                      Divider(),
                      subscriptionDetails(title: 'Status', value: widget.model.status!),
                      Divider(),
                      subscriptionDetails(title: 'Amount', value: "NGN ${widget.model.totalChargeCount!.toString()}"),
                      Divider(),
                      subscriptionDetails(title: 'Subscription Code', value: widget.model.customerSubscriptionId!),
                      Divider(),
                      subscriptionDetails(
                          title: 'Next Charge date',
                          value: getStrDate(DateTime.parse(widget.model.startDateAfterFirstPayment!),
                                  pattern: "yMMMMEEEEd") ??
                              ''),
                      Divider(),

                      Obx(() {
        final paymentLink = _planController.singleSubscriptionCustomer.value.data?[0].customerPaymentLink ?? '';
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Subscription Link ',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      paymentLink,
                      style: const TextStyle(fontSize: 10, color: Colors.blue),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, size: 16),
                    onPressed: () {
                      if (paymentLink.isNotEmpty) {
                        Clipboard.setData(ClipboardData(text: paymentLink));
                        Get.snackbar('Copied', 'Payment link copied to clipboard',
                            snackPosition: SnackPosition.BOTTOM);
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        );      }),
                      
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget subscriptionDetails({required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}
