import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/custom_button.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/features/payment_link/controller/payment_link_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class CreateOneTimeLink extends StatefulWidget {
  const CreateOneTimeLink({Key? key}) : super(key: key);

  @override
  State<CreateOneTimeLink> createState() => _CreateOneTimeLinkState();
}

class _CreateOneTimeLinkState extends State<CreateOneTimeLink> {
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
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _paymentLinkController.isCreateOneTimeLinkLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              createNewLink,
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 18, color: getAppColor(Colors.white)),
            ),
            foregroundColor: getAppColor(Colors.white),
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      child: Column(
                        children: [
                          Flexible(
                            child: ListView(
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    'Create New Payment Link',
                                    style: Theme.of(context).textTheme.titleLarge,
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                LabelTextFormField(
                                  labelstyle: Theme.of(context).textTheme.displaySmall,
                                  labelText: 'Payment Link Name',
                                  hintText: 'Name your payment link',
                                  controller: _paymentLinkName,
                                  validator: (value) {
                                    if (value != '') {
                                      return null;
                                    } else {
                                      return "Payment Link Name cannot be empty";
                                    }
                                  },
                                ),
                                //const SizedBox(height: 20,),
                                LabelTextFormField(
                                  labelstyle: Theme.of(context).textTheme.displaySmall,
                                  labelText: 'Description',
                                  hintText: 'Description',
                                  controller: _description,
                                  validator: (value) {
                                    if (value != '') {
                                      return null;
                                    } else {
                                      return "Description cannot be empty";
                                    }
                                  },
                                ),
                                const Text(
                                    'The payment link name and description will appear on the invoice as entered above'),
                                const SizedBox(
                                  height: 15,
                                ),
                                Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Amount',
                                      style: Theme.of(context).textTheme.displaySmall,
                                    )),
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(
                                            color: const Color.fromRGBO(130, 130, 130, 1),
                                            width: 0.5,
                                          )),
                                      child: const Center(child: Text('NGN')),
                                      height: 48,
                                      width: 60,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Expanded(
                                      child: LabelTextFormField(
                                        hintText: 'Enter Amount customer will pay',
                                        controller: _amount,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          CurrencyTextInputFormatter.currency(name: 'NGN', symbol: '', locale: 'en_NG')
                                        ],
                                        validator: (value) {
                                          if (value != '') {
                                            return null;
                                          } else {
                                            return "Amount cannot be empty";
                                          }
                                        },
                                      ),
                                    ),
                                    // const SizedBox(
                                    //   width: 5,
                                    // ),
                                    // Container(
                                    //   child: const Center(child: Text('per unit')),
                                    //   height: 48,
                                    //   width: 60,
                                    //   decoration: BoxDecoration(
                                    //       borderRadius: BorderRadius.circular(5),
                                    //       border: Border.all(
                                    //         color: const Color.fromRGBO(130, 130, 130, 1),
                                    //         width: 0.5,
                                    //       )),
                                    // ),
                                  ],
                                ),
                                // const Text(
                                //     'Minimum Plan amount is NGN 100, Leave empty to allow customers enter desired amount'),
                                // const SizedBox(
                                //   height: 20,
                                // ),
                                // const Text(
                                //   'Use Custom URL',
                                //   style: TextStyle(fontWeight: FontWeight.bold),
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // // LabelTextFormField(
                                // //   labelstyle: Theme.of(context).textTheme.displaySmall,
                                // //   controller: _customURL,
                                // //   hintText: 'https://services.staging/wayapay.ng/',
                                // // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // const Text(
                                //   'Redirect after payment',
                                //   style: TextStyle(fontWeight: FontWeight.bold),
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // LabelTextFormField(
                                //   labelstyle: Theme.of(context).textTheme.displaySmall,
                                //   controller: _redirectLink,
                                //   hintText: 'https://redirect-link/',
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // const Text(
                                //   'Success Message',
                                //   style: TextStyle(fontWeight: FontWeight.bold),
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // LabelTextFormField(
                                //   labelstyle: Theme.of(context).textTheme.displaySmall,
                                //   controller: _successMessage,
                                //   hintText: 'Message to show after payment',
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // const Text(
                                //   'Phone Number',
                                //   style: TextStyle(fontWeight: FontWeight.bold),
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                // LabelTextFormField(
                                //   labelstyle: Theme.of(context).textTheme.displaySmall,
                                //   hintText: 'Add your phone number',
                                //   controller: _phoneNumber,
                                // ),
                                // const SizedBox(
                                //   height: 5,
                                // ),
                                const Text(
                                  'Add Other Information',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                LabelTextFormField(
                                  labelstyle: Theme.of(context).textTheme.displaySmall,
                                  hintText: 'Add extra information here',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          NormalButtonWidget(
                              loading: _paymentLinkController.isCreateOneTimeLinkLoading.value,
                              buttonText: 'Create Link',
                              width: double.infinity,
                              onpressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _paymentLinkController.createOneTimePaymentLink(
                                      _paymentLinkName.text,
                                      _description.text,
                                      _redirectLink.text,
                                      _successMessage.text,
                                      _amount.text.replaceAll(',', '').split('.').first,
                                      _customURL.text,
                                      _phoneNumber.text);
                                }
                              }),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
