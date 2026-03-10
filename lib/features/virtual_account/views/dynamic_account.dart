import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/features/virtual_account/controller/virtual_account_controller.dart';

class DynamicVAPage extends StatelessWidget {

  const DynamicVAPage({super.key});

  @override
  Widget build(BuildContext context){

    final c=Get.find<VirtualAccountController>();
    final amountCtrl=TextEditingController();

    return Padding(
      padding:const EdgeInsets.all(16),
      child:Column(children:[

        TextField(
          controller:amountCtrl,
          keyboardType:TextInputType.number,
          decoration:const InputDecoration(labelText:"Transaction Amount"),
        ),

        const SizedBox(height:16),

        ElevatedButton(
          style:ElevatedButton.styleFrom(
            backgroundColor:primaryColor,
            foregroundColor:Colors.white),
          onPressed:(){
            c.createDynamicAccount(
  amount: double.parse(amountCtrl.text),
  min: 0,
  max: 999999999,
  onSuccess: () {},
);

          },
          child:const Text("Generate Dynamic Account"),
        ),

        const SizedBox(height:24),

       Obx((){

  if(c.dynamicAccount.isEmpty){
    return const Text("No active dynamic account");
  }

  return Column(children:[
    Text(
      c.dynamicAccount.value,
      style:const TextStyle(fontSize:24,fontWeight:FontWeight.bold)
    ),
    Text("Expires in ${c.expirySeconds.value}s")
  ]);
})

      ]),
    );
  }
}
