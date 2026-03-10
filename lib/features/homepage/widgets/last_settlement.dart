import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/core/helpers/functions.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class LastSettlement extends StatelessWidget {
  const LastSettlement({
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
                      _transactionController.lastSettlement == null
                          ? '  0.00'
                          : " ${formatCurrency(_transactionController.lastSettlement!)}",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 14, color: kPrimaryColor, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 3,
                ),
                _underlineText(context),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Last Settlement',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 15, color: kPrimaryColor)),

                // SizedBox(
                //   height: 5,
                // ),
                Text(
                  _transactionController.lastSettlementDate == null
                      ? 'No Settlement yet'
                      : getStrDate(DateTime.parse(_transactionController.lastSettlementDate!), pattern: "yMMMMEEEEd") ??
                          '',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 10, color: Colors.grey),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _underlineText(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'See all settlements',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: kPrimaryColor,
              // decoration: TextDecoration.underline,
              fontSize: 10),
        ),

        // Spacing between text and underline
        Container(
          width: 85, // Adjust width
          height: 1, // Adjust thickness
          color: getAppColor(kPrimaryColor), // Underline color
        ),
      ],
    );
  }
}
