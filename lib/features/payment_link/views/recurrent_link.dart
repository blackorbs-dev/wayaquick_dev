// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/core/widgets/snack_bar.dart';
import 'package:wayaquick/features/payment_link/controller/payment_link_controller.dart';
import 'package:wayaquick/features/payment_link/model/payment_link_model.dart';

import '../../../core/helpers/strings.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class RecurrentPaymentLinkPage extends StatefulWidget {
  const RecurrentPaymentLinkPage({Key? key, required this.model}) : super(key: key);

  final PaymentLinkModel model;

  @override
  State<RecurrentPaymentLinkPage> createState() => _RecurrentPaymentLinkPageState();
}

class _RecurrentPaymentLinkPageState extends State<RecurrentPaymentLinkPage> with TickerProviderStateMixin {
  String? selectedValue;

  final _formKey = GlobalKey<FormState>();
  final _paymentLinkController = Get.put(PaymentLinkController());

  final TextEditingController _paymentLinkName = TextEditingController();
  final TextEditingController _description = TextEditingController();
  final TextEditingController _amount = TextEditingController();
  final TextEditingController _redirectLink = TextEditingController();
  final TextEditingController _customURL = TextEditingController();
  final TextEditingController _successMessage = TextEditingController();
  final TextEditingController _phoneNumber = TextEditingController();

  @override
  Widget build(BuildContext context) {
    TabController tabController = TabController(length: 3, vsync: this);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(recurrentDetails),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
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
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 80,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15), color: getAppColor(AppColors.primary)),
                        child: Center(
                            child: Text(
                          '0',
                          style: Get.theme.textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.white)),
                        )),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(noOfSub),
                    ],
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 80,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15), color: getAppColor(AppColors.primary)),
                        child: Center(
                            child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'NGN',
                              style: Get.theme.textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.white)),
                            ),
                            Text(
                              '${widget.model.payableAmount! * widget.model.totalCount!}',
                              style: Get.theme.textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.white)),
                            )
                          ],
                        )),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(totalSubRev),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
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
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Status: ${widget.model.status!}',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontSize: 20,
                            color: getAppColor(Colors.black),
                          ),
                    ),
                    Container(
                      width: 30,
                      color: kPrimaryColor,
                      height: 3,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Divider(),
                    detailsTile(title: 'Payment Link Name', value: widget.model.paymentLinkName!),
                    const Divider(),
                    Column(
                      children: [
                        Text(
                          'Payment Link',
                          style: TextStyle(
                              fontSize: Get.textScaleFactor * 14,
                              color: getAppColor(Colors.black),
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        GestureDetector(
                          onTap: () {
                            WayaSnackBar.launchURL(Get.context!, widget.model.customerPaymentLink!);
                          },
                          child: Text(
                            widget.model.customerPaymentLink!,
                            style: TextStyle(
                                fontStyle: FontStyle.italic,
                                fontSize: Get.textScaleFactor * 12,
                                color: Colors.blueAccent),
                          ),
                        ),
                      ],
                    ),
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        separatorBuilder: (context, index) {
                          return const Divider();
                        },
                        itemCount: 0,
                        itemBuilder: ((context, index) {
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
                                  decoration: const BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              title: Text(
                                'Go Tv Subscriptions',
                                style: _textStyle(fontsize: 14),
                              ),
                              subtitle: Text('this is a subtitle', style: _textStyle(color: AppColors.grayColor)),
                              trailing: Text(
                                'NGN 500.00 / Monthly',
                                style: _textStyle(
                                  fontsize: 12,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget detailsTile({required String title, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w600),
          ),
          Text(
            value,
            style: TextStyle(fontSize: 12),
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
}
