// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/customers/controller/customer_controller.dart';
import 'package:wayaquick/features/customers/model/customer_model.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';

import '../../../constants/dark_mode_helper.dart';
import '../../transaction/controller/transaction_controller.dart';

class CustomersDetails extends StatefulWidget {
  const CustomersDetails({Key? key, required this.model}) : super(key: key);

  final CustomerModel model;

  @override
  State<CustomersDetails> createState() => _CustomersDetailsState();
}

class _CustomersDetailsState extends State<CustomersDetails> with TickerProviderStateMixin {
  final _controller = Get.find<TransactionController>();
  final _customerController = Get.find<CustomerController>();
  List<TransactionModel> newlist = [];

  bool avoidCustomer = false;

  void getCustomerTransaction(TransactionModel data) {
    newlist = _controller.transList.where((element) => element.customerId! == data.customerId!).toList();
    newlist.forEach(((element) => print(element.customerId!)));
  }

  @override
  void initState() {
    avoidCustomer =
        _customerController.introdata.read(widget.model.customerId!) ?? widget.model.customerAvoided ?? false;

    _controller.getAllTransaction();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 3, vsync: this);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Customer Details Page'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: getAppColor(Colors.white),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: const Offset(0, 0), // changes position of shadow
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Container(
                  padding: EdgeInsets.all(20),
                  //height: 50,
                  child: Center(
                      child: Text(
                    widget.model.firstName![0],
                    style: TextStyle(color: getAppColor(Colors.white), fontSize: 20),
                  )),
                  decoration: BoxDecoration(color: Color.fromRGBO(6, 74, 114, 1), shape: BoxShape.circle),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  widget.model.customerEmail!,
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(widget.model.fullName),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 10,
                ),
                TabBar(
                  controller: tabController,
                  labelColor: getAppColor(Colors.black),
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Details'),
                    Tab(text: 'Transactions'),
                    Tab(text: 'Subscription'),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Expanded(
            child: TabBarView(controller: tabController, children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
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
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Phone'),
                                Text(widget.model.customerPhone!),
                              ],
                            ),
                          ),
                          Divider(),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Customer Id'),
                                Text(
                                  widget.model.customerId!,
                                  style: TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Added date'),
                                Text(
                                  getStrDate(DateTime.parse(widget.model.createdDate!), pattern: "yMMMMEEEEd") ?? '',
                                  style: TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Status'),
                                Text(
                                  widget.model.status!,
                                  style: TextStyle(fontSize: 14, color: Colors.green, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          Divider(),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      width: double.infinity,
                      height: 45,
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
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              'Avoid this Customer',
                              style: TextStyle(color: getAppColor(Colors.black)),
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Switch(
                                activeColor: primaryColor,
                                value: avoidCustomer,
                                onChanged: (value) {
                                  avoidCustomer = value;
                                  setState(() {
                                    if (avoidCustomer) {
                                      showSnackBar(content: 'Customer Successfully avoided!', title: 'Successful');
                                    } else {
                                      showSnackBar(content: 'Customer Allowed!', title: 'Successful');
                                    }
                                  });
                                  _customerController.introdata.write(widget.model.customerId!, avoidCustomer);
                                  _customerController.avoidCustomer(widget.model.customerId!, avoidCustomer);
                                })
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    // Container(
                    //   width: double.infinity,
                    //   height: 70,
                    //   decoration: BoxDecoration(
                    //     color: getAppColor(Colors.white),
                    //     boxShadow: [
                    //       BoxShadow(
                    //         color: Colors.grey.withOpacity(0.2),
                    //         spreadRadius: 1,
                    //         blurRadius: 4,
                    //         offset: const Offset(0, 2), // changes position of shadow
                    //       ),
                    //     ],
                    //   ),
                    //   child: Center(
                    //     child: Row(
                    //       mainAxisAlignment: MainAxisAlignment.center,
                    //       children: [
                    //         CustomSvg(assetName: phoneSvg),
                    //         const SizedBox(
                    //           width: 15,
                    //         ),
                    //         Text(
                    //           'Call Customer',
                    //           style: TextStyle(color: kPrimaryColor),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // )
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 150,
                    ),
                    Text('No Transactions Yet'),
                  ],
                ),
                //  child: Obx(() {
                // if (_controller.isListLoading.value) {
                //   return const Center(child: CircularProgressIndicator());
                // } else if (_controller.errorMessage.isNotEmpty) {
                //   return const Center(child: Text('An error occurred'));
                // } else if (_controller.transList.isEmpty) {
                //   return const Center(
                //     child: Text(
                //       'No Transactions yet',
                //       style: TextStyle(color: getAppColor(Colors.black)),
                //     ),
                //   );
                // } else if (_controller.newList.isEmpty) {
                //   return const Center(
                //     child: Text(
                //       'No Records found',
                //       style: TextStyle(color: getAppColor(Colors.black)),
                //     ),
                //   );
                // } else {
                //   return ListView.separated(
                //     separatorBuilder: (context, index) {
                //       return const Divider();
                //     },
                //     itemCount: _controller.newList.length,
                //     itemBuilder: ((context, index) {
                //       TransactionModel model  = _controller.newList[index];
                //       return activityTile(model);
                //     }),
                //   );
                // }
                //}),
              ),
              Expanded(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 150,
                    ),
                    Text('No Subscriptions Yet'),
                  ],
                ),
                // child: Obx(() {
                //   if (_controller.isListLoading.value) {
                //     return const Center(child: CircularProgressIndicator());
                //   } else if (_controller.errorMessage.isNotEmpty) {
                //     return const Center(child: Text('An error occurred'));
                //   } else if (_controller.transList.isEmpty) {
                //     return const Center(
                //       child: Text(
                //         'No Subscriptions yet',
                //         style: TextStyle(color: getAppColor(Colors.black)),
                //       ),
                //     );
                //   } else if (_controller.newList.isEmpty) {
                //     return const Center(
                //       child: Text(
                //         'No Records found',
                //         style: TextStyle(color: getAppColor(Colors.black)),
                //       ),
                //     );
                //   } else {
                //     return ListView.separated(
                //       separatorBuilder: (context, index) {
                //         return const Divider();
                //       },
                //       itemCount: _controller.newList.length,
                //       itemBuilder: ((context, index) {
                //         TransactionModel model  = _controller.newList[index];
                //         return activityTile(model);
                //       }),
                //     );
                //   }
                // }),
              ),
            ]),
          )
        ],
      ),
    );
  }

  TextStyle? _textStyle({double fontsize = 15, Color color = Colors.black}) {
    return Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: color,
          fontSize: fontsize,
        );
  }

  Widget activityTile(TransactionModel model) {
    return GestureDetector(
      onTap: () {},
      child: ListTile(
        minLeadingWidth: 10,
        visualDensity: const VisualDensity(vertical: -4),
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          child: Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
              color: getTransColor(model.status!),
              shape: BoxShape.circle,
            ),
          ),
        ),
        title: Text(
          "NGN ${model.amount!.toString()}",
          style: _textStyle(),
        ),
        subtitle: Text(model.customerName!, style: _textStyle(color: AppColors.grayColor)),
        trailing: Text(
          getStrDate(DateTime.parse(model.tranDate!), pattern: "yMMMMEEEEd") ?? '',
          style: _textStyle(fontsize: 12, color: AppColors.grayColor),
        ),
      ),
    );
  }
}
