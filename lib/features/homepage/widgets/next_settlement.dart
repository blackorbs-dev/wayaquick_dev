import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/dark_mode_helper.dart';

class NextSettlement extends StatelessWidget {
  const NextSettlement({
    Key? key,
    required TransactionController transactionController,
  })  : _transactionController = transactionController,
        super(key: key);

  final TransactionController _transactionController;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 65,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: getAppColor(AppColors.white),
            border: Border.all(
              //width: 1.5,
              color: getAppColor(AppColors.background),
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/currency.svg',
                      width: 25,
                      height: 25,
                      // color: getAppColor(Colors.white),
                    ),
                    Text(
                      _transactionController.nextSettlement == null
                          ? '  0.00'
                          : "  ${formatCurrency(_transactionController.nextSettlement!)}",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 14, color: kPrimaryColor, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Next Settlement',
                    textAlign: TextAlign.right,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 15, color: kPrimaryColor)),
                Text(
                  _transactionController.nextSettlementDate == null
                      ? 'No settlement yet'
                      : getStrDate(DateTime.parse(_transactionController.nextSettlementDate!), pattern: "yMMMMEEEEd") ??
                          '',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 10, color: Colors.grey),
                  textAlign: TextAlign.right,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
