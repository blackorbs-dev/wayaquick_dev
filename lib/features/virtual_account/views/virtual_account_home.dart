import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/virtual_account/controller/virtual_account_controller.dart';
import 'package:wayaquick/features/virtual_account/views/dynamic_account.dart';
import 'package:wayaquick/features/virtual_account/views/static_account.dart';



class VirtualAccountsHome extends StatelessWidget {
  const VirtualAccountsHome({super.key});

  @override
  Widget build(BuildContext context) {
    
    Get.put(VirtualAccountController());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Virtual Accounts"),
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          centerTitle: true,
          bottom: const TabBar(
    labelStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),  
    unselectedLabelStyle: TextStyle(fontSize: 16),                   
    tabs: [
      Tab(text: "Static"),
      Tab(text: "Dynamic"),
    ],
  ),
        ),
        body: const TabBarView(
          children: [
            StaticVAPage(),
            DynamicVAPage(),
          ],
        ),
      ),
    );
  }
}
