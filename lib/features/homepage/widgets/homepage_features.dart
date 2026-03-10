// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/core/helpers/dialog_box.dart';
import 'package:wayaquick/core/widgets/dashboard_item.dart';
import 'package:wayaquick/features/customers/views/customers.dart';
import 'package:wayaquick/features/dispute/views/dispute.dart';
import 'package:wayaquick/features/payment_link/views/create_link.dart';
import 'package:wayaquick/features/payment_link/views/payment_links.dart';
import 'package:wayaquick/features/plan_subscriptions/views/create_plan_sub.dart';
import 'package:wayaquick/features/plan_subscriptions/views/plan_and_subscription.dart';
import 'package:wayaquick/features/settlements/views/settlements.dart';
import 'package:wayaquick/features/transaction/views/transaction.dart';
import 'package:wayaquick/features/transaction/views/transaction_landing.dart';
import 'package:wayaquick/features/transaction/views/withdrawal_history.dart';

import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class HomePageFeatures extends StatefulWidget {
  const HomePageFeatures({
    Key? key,
  }) : super(key: key);

  @override
  State<HomePageFeatures> createState() => _HomePageFeaturesState();
}

class _HomePageFeaturesState extends State<HomePageFeatures> {
  TextStyle? _textStyle() {
    return Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: getAppColor(Colors.white),
          fontSize: Get.textScaleFactor * 10,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: getAppColor(AppColors.primary2), borderRadius: const BorderRadius.all(Radius.circular(20))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Features',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    color: getAppColor(Colors.white),
                  ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              width: 20,
              color: getAppColor(Colors.white),
              height: 3,
            ),
            const SizedBox(
              height: 10,
            ),
            Row(children: <Widget>[
              DashboardItem(
                onTap: () {
                  // showComingSoon();
                  Get.to(() => const TransactionLanding());
                },
                useSubtitle: false,
                useColoring: true,
                icon: 'transactions',
                text: 'Transactions',
                textStyle: _textStyle(),
              ),
              DashboardItem(
                onTap: () {
                  // showComingSoon(context);
                  Get.to(() => const Settlements());
                },
                useSubtitle: false,
                useColoring: true,
                icon: 'settlements',
                text: 'Settlements',
                textStyle: _textStyle(),
              ),
              DashboardItem(
                onTap: () {
                  //showComingSoon(context);
                  Get.to(() => const Customers());
                },
                useSubtitle: false,
                useColoring: true,
                icon: 'customers',
                text: 'Customers',
                textStyle: _textStyle(),
              ),
            ]),
            Row(children: <Widget>[
              DashboardItem(
                onTap: () {
                  //showComingSoon(context);
                  Get.to(() => const PlanAndSubscription());
                },
                useSubtitle: false,
                useColoring: true,
                icon: 'subscriptions',
                text: 'Subscriptions',
                textStyle: _textStyle(),
              ),
              DashboardItem(
                onTap: () {
                  //showComingSoon(context);
                  Get.to(() => const PaymentLinks());
                },
                useSubtitle: false,
                useColoring: true,
                icon: 'transactions',
                text: 'Payment Link',
                textStyle: _textStyle(),
              ),
              DashboardItem(
                useSubtitle: false,
                useColoring: true,
                icon: 'settlements',
                text: 'Dispute',
                onTap: () {
                  //showComingSoon(context);
                  Get.to(() => const Dispute());
                },
                textStyle: _textStyle(),
              ),
            ]),
          ],
        ));
  }
}
