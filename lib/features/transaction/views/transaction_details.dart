// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/transaction/model/transaction_model.dart';
import 'package:wayaquick/features/transaction/views/trans_customers_details.dart';
import 'package:wayaquick/features/transaction/views/transaction_receipt.dart';

import '../../../constants/dark_mode_helper.dart';

class TransactionDetails extends StatefulWidget {
  const TransactionDetails({Key? key, required this.model}) : super(key: key);

  final TransactionModel model;

  @override
  State<TransactionDetails> createState() => _TransactionDetailsState();
}

class _TransactionDetailsState extends State<TransactionDetails> with TickerProviderStateMixin {
  ScreenshotController screenshotController = ScreenshotController();
  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Transaction Details'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
        actions: [
          IconButton(
              onPressed: () {
                Get.to(TransactionReceipt(model: widget.model));
              },
              icon: Icon(Icons.download, color: getAppColor(Colors.white)))
        ],
      ),
      // backgroundColor: getAppColor(Colors.white),
      body: Screenshot(
        controller: screenshotController,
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
                    offset: const Offset(0, 0), // changes position of shadow
                  ),
                ],
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Text('NGN ${widget.model.amount}', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17)),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    child: Text(widget.model.status!),
                    decoration: BoxDecoration(
                      color: getTransColor(widget.model.status!),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TabBar(
                    controller: tabController,
                    labelColor: getAppColor(Colors.black),
                    unselectedLabelColor: Colors.grey,
                    tabs: const [
                      Tab(text: 'Payment'),
                      Tab(text: 'Analytics'),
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
                      customerDetails(),
                      SizedBox(
                        height: 10,
                      ),
                      transactionDetails(),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        width: double.infinity,
                        height: 60,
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomSvg(assetName: recurringSvg),
                              const SizedBox(
                                width: 15,
                              ),
                              Text(
                                'Refund',
                                style: TextStyle(color: kPrimaryColor),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  child: Center(
                    child: Text('Coming soon', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget transactionDetails() {
    return Container(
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
          detailsTile(
            'Paid on',
            getStrDate(DateTime.parse(widget.model.tranDate!), pattern: "yMMMMEEEEd") ?? '',
          ),
          Divider(),
          detailsTile('Reference Id', widget.model.refNo!),
          Divider(),
          detailsTile('Channel', widget.model.channel!),
          Divider(),
          detailsTile('Wayapay fees', widget.model.fee!.toString()),
        ],
      ),
    );
  }

  Widget detailsTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget receiptDetailsTile({required String title, required String value, TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: getGreyTextColor(context)),
          ),
          SizedBox(
            width: 10.w,
          ),
          Expanded(
              child: Text(
            value,
            style: style ?? Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 12),
            textAlign: TextAlign.justify,
          )),
        ],
      ),
    );
  }

  Widget customerDetails() {
    return GestureDetector(
      onTap: () {
        Get.to(() => TransactionCustomersDetails(
              model: widget.model,
            ));
      },
      child: Container(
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
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              //height: 50,
              child: Center(
                  child: Text(
                widget.model.customerName![0],
                style: TextStyle(color: getAppColor(Colors.white)),
              )),
              decoration: BoxDecoration(color: Color.fromRGBO(6, 74, 114, 1), shape: BoxShape.circle),
            ),
            SizedBox(
              width: 15,
            ),
            Expanded(child: Text(widget.model.customerName!)),
            Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
