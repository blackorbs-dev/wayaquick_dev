import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/virtual_account/controller/virtual_account_controller.dart';

class StaticVAPage extends StatelessWidget {
  const StaticVAPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<VirtualAccountController>();

    return Obx(() {
    
      if (!c.hasAccount.value) {
        return Center(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white),
            onPressed: () async {
              final ok = await Get.dialog(
                AlertDialog(
                  title: const Text("Generate a WayaBank account"),
                  content: const Text(
                      "Proceed to request WayaBank account?"),
                  actions: [
                    TextButton(
                      onPressed: () => Get.back(result: false),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () => Get.back(result: true),
                      child: const Text("Continue"),
                    ),
                  ],
                ),
              );

              if (ok != true) return;

              Get.dialog(
                WillPopScope(
                  onWillPop: () async => false,
                  child: const AlertDialog(
                    content: Row(
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(width: 16),
                        Expanded(
                            child: Text("Creating account...")),
                      ],
                    ),
                  ),
                ),
                barrierDismissible: false,
              );

              c.requestStaticAccount(
                onSuccess: () {
                  if (Get.isDialogOpen!) Get.back();
                  Get.snackbar(
                      "Success", "Static account created successfully");
                },
              );
            },
            child: const Text("Request WayaBank Account"),
          ),
        );
      }

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _card("Bank Name", c.bankName.value),
          _card("Account Number", c.accountNumber.value),
          _card("Wallet Balance", "₦${c.balance.value}"),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _btn("Top-up", () {
                  _showTopup(c);
                }),
              ),
              const SizedBox(width: 10),
              Expanded(child: _btn("Payout", () {}))
            ],
          ),

          const SizedBox(height: 30),

       
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Transaction History",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.filter_alt),
                onPressed: () =>
                    _showFilterBottomSheet(context, c),
              )
            ],
          ),

          const SizedBox(height: 10),

          TextField(
            onChanged: (value) {
              c.searchQuery.value = value;
            },
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12),
              hintText: "Search by reference",
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

       
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: c.isListLoading.value
                ? const Padding(
                    padding: EdgeInsets.all(40),
                    child: Center(
                        child:
                            CircularProgressIndicator()),
                  )
                : c.transactions.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(40),
                        child: Center(
                            child: Text(
                                "No Transactions yet")),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1),
                        itemCount: c.transactions
                            .where((t) =>
                                (t["transactionReference"] ??
                                        "")
                                    .toString()
                                    .toLowerCase()
                                    .contains(c
                                        .searchQuery
                                        .value
                                        .toLowerCase()))
                            .length,
                        itemBuilder: (context, index) {
                          final filtered =
                              c.transactions
                                  .where((t) =>
                                      (t["transactionReference"] ??
                                              "")
                                          .toString()
                                          .toLowerCase()
                                          .contains(c
                                              .searchQuery
                                              .value
                                              .toLowerCase()))
                                  .toList();

                          final t = filtered[index];

                          return _transactionTile(t);
                        },
                      ),
          ),
        ],
      );
    });
  }

 
  Widget _transactionTile(dynamic data) {
    final status = data["status"] ?? "SUCCESS";
    final amount = data["amount"] ?? 0;
    final date = data["transactionDate"] ?? "";

    Color statusColor;

    switch (status) {
      case "FAILED":
        statusColor = Colors.red;
        break;
      case "PENDING":
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.green;
    }

    return ListTile(
      visualDensity:
          const VisualDensity(vertical: -3),
      leading: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: statusColor,
          shape: BoxShape.circle,
        ),
      ),
      title: Text(
        "₦$amount",
        style: const TextStyle(
            fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        data["transactionReference"] ?? "",
        style:
            const TextStyle(color: Colors.grey),
      ),
      trailing: Text(
        date.toString().length >= 10
            ? date.toString().substring(0, 10)
            : "",
        style: const TextStyle(
            fontSize: 11, color: Colors.grey),
      ),
    );
  }

  
  void _showFilterBottomSheet(
      BuildContext context,
      VirtualAccountController c) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
            top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Filter Transactions",
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
                hint: const Text("Status"),
                items: const [
                  DropdownMenuItem(
                      value: "SUCCESS",
                      child: Text("SUCCESS")),
                  DropdownMenuItem(
                      value: "FAILED",
                      child: Text("FAILED")),
                  DropdownMenuItem(
                      value: "PENDING",
                      child: Text("PENDING")),
                ],
                onChanged: (val) {
                  c.selectedStatus.value =
                      val ?? "";
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    c.applyFilters();
                    Navigator.pop(context);
                  },
                  child:
                      const Text("Apply Filter"),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    c.selectedStatus.value = "";
                    c.loadTransactions();
                    Navigator.pop(context);
                  },
                  child:
                      const Text("Clear Filter"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _btn(String t, VoidCallback onTap) =>
      ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white),
        onPressed: onTap,
        child: Text(t),
      );


  Widget _card(String t, String v) =>
      Container(
        margin:
            const EdgeInsets.only(bottom: 12),
        padding:
            const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: Colors.black
                    .withOpacity(.05),
                blurRadius: 10)
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(t,
                style: const TextStyle(
                    color: Colors.grey)),
            const SizedBox(height: 6),
            Text(v,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight:
                        FontWeight.bold))
          ],
        ),
      );

 
  void _showTopup(
      VirtualAccountController c) {
    Get.bottomSheet(
      Container(
        padding:
            const EdgeInsets.all(20),
        color: Colors.white,
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            ListTile(
              title:
                  const Text("Bank Transfer"),
              onTap: () =>
                  c.topupWallet(
                amount: 10000,
                method: "BANK",
                onSuccess: () {},
              ),
            ),
            ListTile(
              title: const Text("Card"),
              onTap: () =>
                  c.topupWallet(
                amount: 5000,
                method: "CARD",
                onSuccess: () {},
              ),
            ),
            ListTile(
              title:
                  const Text("Payattitude"),
              onTap: () =>
                  c.topupWallet(
                amount: 7000,
                method: "PAYATTITUDE",
                onSuccess: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }

  
}
