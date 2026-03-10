import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/csv_mixin.dart';
import 'package:wayaquick/features/plan_subscriptions/controller/plan_controller.dart';
import 'package:wayaquick/features/plan_subscriptions/model/plans_model.dart';

import '../../../constants/dark_mode_helper.dart';

class PlanDetails extends StatefulWidget with TerminalMixin {
  const PlanDetails({Key? key, required this.model}) : super(key: key);

  final PlansModel model;

  @override
  State<PlanDetails> createState() => _PlanDetailsState();
}

class _PlanDetailsState extends State<PlanDetails> {
  final PlanController _planController = Get.put(PlanController());

  @override
  void initState() {
    super.initState();
     print('Plan ID: ${widget.model.planId}');
  print('Plan Name: ${widget.model.planName}');
  print('Raw JSON: ${widget.model.toJson()}');
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Plan Details'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        actions: [
          IconButton(
              onPressed: () {
                List<List<dynamic>> data = [
                  <String>['Plan Status', widget.model.status!],
                  <String>['Plan Name', widget.model.planName!],
                  <String>['Plan Description', widget.model.planDescription!],
                  <String>['Plan Id', widget.model.planId!],
                  <String>['Plan Interval', widget.model.interval!],
                  <String>['Max.Number of Payments', widget.model.totalRevenueGenerated!.toString()],
                  <String>['Total Revenue', widget.model.totalRevenueGenerated!.toString()],
                  <String>[
                    'Date Created',
                    getStrDate(DateTime.parse(widget.model.createdAt!), pattern: "yMMMMEEEEd") ?? ''
                  ],
                ];

                widget.exportToCsv(data, widget.model.planId ?? "plan_details");
              },
              icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        ],
      ),
      //backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          const SizedBox(
            height: 15,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: const BoxDecoration(
                      //color: getAppColor(Colors.white),
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.grey.withOpacity(0.2),
                      //     spreadRadius: 1,
                      //     blurRadius: 4,
                      //     offset:
                      //     const Offset(0, 2), // changes position of shadow
                      //   ),
                      // ],
                      ),
                  child: Column(
                    children: [
                      planDetails(title: 'Plan Status', value: widget.model.status!),
                      const Divider(),
                      planDetails(title: 'Plan Name', value: widget.model.planName!),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Plan Description',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Expanded(
                              child: Text(widget.model.planDescription!,
                                  textAlign: TextAlign.end, style: const TextStyle(fontSize: 12))),
                        ],
                      ),
                      const Divider(),
                      planDetails(title: 'Plan Id', value: widget.model.planId!),
                      const Divider(),
                      planDetails(title: 'Plan Interval', value: widget.model.interval!),
                      const Divider(),
                      planDetails(
                          title: 'Max.Number of Payments',
                          value: "NGN ${widget.model.totalRevenueGenerated!.toString()}"),
                      const Divider(),
                      planDetails(title: 'Total Revenue', value: widget.model.totalRevenueGenerated!.toString()),
                      const Divider(),
                      planDetails(
                        title: 'Date Created',
                        value: getStrDate(DateTime.parse(widget.model.createdAt!), pattern: "yMMMMEEEEd") ?? '',
                      ),
                      const Divider(),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 45,
                ),
                // Row(
                //   children: [
                //     Expanded(
                //         child: BtnElevated(
                //           child: const Text('Update Plan'),
                //           onPressed: (){
                //             //Get.to(() => const CreateNewPlan());
                //           },
                //         ),
                //     ),
                //     const SizedBox(
                //       width: 60,
                //     ),
                //     Expanded(
                //         child: BtnElevated(
                //           child: const Text('Delete Plan'),
                //           onPressed: (){
                //            // PlansModel model = _planController.planResponse[index];
                //             _planController.deletePlan(planId: widget.model.planId!);
                //           },
                //         )),
                //   ],
                // ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget planDetails({required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}
