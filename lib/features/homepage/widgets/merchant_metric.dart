import 'package:flutter/material.dart';
import 'package:wayaquick/core/widgets/dashboard_item.dart';
import 'package:wayaquick/features/transaction/controller/transaction_controller.dart';

class MerchantMetrics extends StatelessWidget {
  const MerchantMetrics({
    Key? key,
    required TransactionController transactionController,
  })  : _transactionController = transactionController,
        super(key: key);

  final TransactionController _transactionController;

  @override
  Widget build(BuildContext context) {
    return Row(children: <Widget>[
      DashboardItem(
        icon: 'grossrevenue',
        text: _transactionController.grossRevenue == null ? 'NGN 0.00' : "NGN ${_transactionController.grossRevenue}",
        subtitle: 'Gross Revenue',
      ),
      DashboardItem(
        icon: 'netrevenue',
        text: _transactionController.netRevenue == null ? 'NGN 0.00' : "NGN ${_transactionController.netRevenue}",
        subtitle: 'Net Revenue',
      ),
      DashboardItem(
        icon: 'commission',
        text: _transactionController.commision == null ? 'NGN 0.00' : "NGN ${_transactionController.commision}",
        subtitle: 'Commission',
      ),
    ]);
  }
}
