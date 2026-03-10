// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../core/helpers/utils.dart';
import '../../../constants/dark_mode_helper.dart';
import '../controller/transaction_controller.dart';
import '../model/transaction_model.dart';

class TransactionCustomersDetails extends StatefulWidget {
  const TransactionCustomersDetails({Key? key, required this.model}) : super(key: key);

  final TransactionModel model;

  @override
  State<TransactionCustomersDetails> createState() => _TransactionCustomersDetailsState();
}

class _TransactionCustomersDetailsState extends State<TransactionCustomersDetails> with TickerProviderStateMixin {
  final _controller = Get.find<TransactionController>();
  List<TransactionModel> newlist = [];
  int numberofSuccesfulTrans = 0;
  int totalAmountSpent = 0;

  getNoSuccesfulPayment() {
    var res = newlist.where((element) => element.status == 'SUCCESSFUL').toList();
    numberofSuccesfulTrans = res.length;
    if (res.isNotEmpty) {
      for (var element in res) {
        totalAmountSpent += element.amount!;
      }
    }
  }

  void getCustomerTranasaction(TransactionModel data) {
    newlist = _controller.transList.where((element) => element.customerId! == data.customerId!).toList();
    //newlist.forEach(((element) => print(element.customerId)));
    getNoSuccesfulPayment();
  }

  @override
  void initState() {
    getCustomerTranasaction(widget.model);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 2, vsync: this);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Customer Details Page'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          customerDetails(tabController),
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
                          detailsTile('Phone', widget.model.customerPhone!),
                          Divider(),
                          detailsTile('Customer Id', widget.model.customerId!),
                          Divider(),
                          detailsTile('Successful Payments', numberofSuccesfulTrans.toString()),
                          Divider(),
                          detailsTile('Total Spend', "NGN ${totalAmountSpent.toString()}"),
                          Divider(),
                        ],
                      ),
                    ),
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
                            CustomSvg(assetName: phoneSvg),
                            const SizedBox(
                              width: 15,
                            ),
                            Text(
                              'Call Customer',
                              style: TextStyle(color: kPrimaryColor),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              ListView.separated(
                separatorBuilder: (context, index) {
                  return const Divider();
                },
                itemCount: newlist.length,
                itemBuilder: ((context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: ListTile(
                      minLeadingWidth: 10,
                      visualDensity: const VisualDensity(vertical: -4),
                      leading: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            color: getTransColor(newlist[index].status!),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      title: Text(
                        "NGN ${newlist[index].amount.toString()}",
                        style: _textStyle(),
                      ),
                      subtitle: Text(newlist[index].customerEmail!, style: _textStyle(color: AppColors.grayColor)),
                      trailing: Text(
                        getStrDate(DateTime.parse(newlist[index].tranDate!), pattern: "yyyy-MM-dd") ?? '',
                        style: _textStyle(fontsize: 12, color: AppColors.grayColor),
                      ),
                    ),
                  );
                }),
              ),
            ]),
          )
        ],
      ),
    );
  }

  Widget customerDetails(TabController tabController) {
    return Container(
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
              widget.model.customerName![0],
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
          Text(widget.model.customerName!),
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
            ],
          ),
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

  Widget detailsTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
