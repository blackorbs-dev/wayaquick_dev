import 'dart:io';

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/helpers/date_util.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/dispute/model/dispute_model.dart';


import '../../../core/Theme/app_color.dart';
import '../../../core/network/dialog_help.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../constants/dark_mode_helper.dart';
import '../controller/dispute_controller.dart';

class DisputeResponseNeededScreen extends StatefulWidget {
  const DisputeResponseNeededScreen({Key? key, required this.model}) : super(key: key);

  final DisputeModel model;

  @override
  DisputeResponseNeededScreenState createState() => DisputeResponseNeededScreenState();
}

class DisputeResponseNeededScreenState extends State<DisputeResponseNeededScreen> {
  final DisputeController _disputeController = Get.put(DisputeController());

  checkUpdateSuccess() {
    if (_disputeController.isSuccess.value == true) {
      setState(() {
        _disputeController.isSuccess.value;
        // Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
          inAsyncCall: _disputeController.isResponseLoading.value,
          child: DefaultTabController(
            length: 2,
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              backgroundColor: const Color(0xffF2F2F2),
              appBar: AppBar(
                foregroundColor: getAppColor(Colors.white),
                title: Text('Dispute',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: getAppColor(Colors.white))),
                centerTitle: true,
                backgroundColor: getAppColor(AppColors.primary),
                elevation: 0,
              ),
              body: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dispute Ticket I.D ${widget.model.createdBy!}'),
                    const SizedBox(
                      height: 20,
                    ),
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                      child: Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Status',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.disputeResolutionStatus!.toString(),
                                        style: TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 12,
                                            color: getAppColor(Colors.black))),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Text('Transaction',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text('N ${widget.model.transactionAmount!}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Customer Name',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.customerName!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Text('Customer Email',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.customerEmail!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Created At',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(
                                        getStrDate(DateTime.parse(widget.model.dateCreated!), pattern: "yMMMMEEEEd") ??
                                            '',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Text('Reference ID',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.referenceId!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Due in',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(
                                        getStrDate(DateTime.parse(widget.model.merchantDueDate!),
                                                pattern: "yMMMMEEEEd") ??
                                            '',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Text('Dispute Type',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.disputeType!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Detail Reason for dispute',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xff777777),
                                          fontSize: 15,
                                        )),
                                    Text(widget.model.reasonForDispute!,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 12,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Expanded(
                      child: Container(
                          decoration: BoxDecoration(
                            color: getAppColor(Colors.white),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          // height: MediaQuery.of(context).size.height * 0.4,
                          child: Column(
                            children: [
                              const DisputeChargeBackTabBar(),
                              Expanded(
                                child: TabBarView(
                                  children: [
                                    DisputeAcceptChargeBackTab(model: widget.model),
                                    DisputeRejectChargeBackTab(disputeModel: widget.model),
                                  ],
                                ),
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}

class DisputeChargeBackTabBar extends StatefulWidget {
  const DisputeChargeBackTabBar({Key? key}) : super(key: key);

  @override
  State<DisputeChargeBackTabBar> createState() => _DisputeChargeBackTabBarState();
}

class _DisputeChargeBackTabBarState extends State<DisputeChargeBackTabBar> {
  @override
  Widget build(BuildContext context) {
    return TabBar(
      indicatorColor: getAppColor(AppColors.primary),
      indicatorSize: TabBarIndicatorSize.label,
      indicatorWeight: 3,
      labelColor: getAppColor(AppColors.primary),
      unselectedLabelColor: AppColors.grayColor,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      tabs: const [
        Tab(
          text: 'Accept Chargeback',
        ),
        Tab(
          text: 'Reject Chargeback',
        ),
      ],
    );
  }
}

class DisputeAcceptChargeBackTab extends StatefulWidget {
  const DisputeAcceptChargeBackTab({Key? key, required this.model}) : super(key: key);

  final DisputeModel model;

  @override
  State<DisputeAcceptChargeBackTab> createState() => _DisputeAcceptChargeBackTabState();
}

class _DisputeAcceptChargeBackTabState extends State<DisputeAcceptChargeBackTab> {
  var formkey = GlobalKey<FormState>();
  final DisputeController _disputeController = Get.put(DisputeController());

  checkUpdateSuccess() {
    setState(() {
      if (_disputeController.isSuccess.value == false) {
        Navigator.pop(context);
      } else {
        _disputeController.isSuccess.value;
        // Navigator.pop(context);
      }
    });
  }

  checkResponse() {
    // print("IGOTSOMETHING: ${_disputeController.isMessage.value}");
    // print("IGOTSOMETHINGCODE: ${_disputeController.isCode.value}");
    // if(_disputeController.isMessage.value.contains("Dispute not found")){
    //   showCSDialog(context, "Dispute not found");
    //   Navigator.pop(context);
    // }else if(_disputeController.isMessage.value.contains("Transaction reference does not belong to this merchant")){
    //   showCSDialog(context, "Transaction reference does not belong to this merchant");
    //   Navigator.pop(context);
    // } else if(_disputeController.isCode.value.isEqual(0)){
    //   showCSDialog(context, "Success");
    //   Navigator.pop(context);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _disputeController.isResponseLoading.value,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ListView(children: [
            Form(
              key: formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                      "By accepting this chargeback, you’re instructing us to process a refund that will be deducted from your next settlement."),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "How much should we refund?",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "NGN ${widget.model.transactionAmount!}",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      controller: _disputeController.amountToRefund,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Please enter amount";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  // Container(
                  //   height: 50,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(10),
                  //     border: Border.all(color: Colors.grey[300]!),
                  //   ),
                  //   child: Center(
                  //     child: Padding(
                  //       padding: const EdgeInsets.only(left: 8.0),
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Text("Full Refund (NGN ${widget.model.transactionAmount!})"),
                  //           IconButton(
                  //               onPressed: () {},
                  //               icon: const Icon(Icons.arrow_drop_down_outlined))
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Add a comment [Optional]",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      controller: _disputeController.comment,
                    ),
                  ),
                  Obx(
                    () => ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: NormalButtonWidget(
                          loading: _disputeController.isLoading.value,
                          buttonText: 'Accept Chargeback',
                          width: double.infinity,
                          radius: 10,
                          onpressed: () {
                            if (formkey.currentState!.validate()) {
                              _disputeController.acceptDispute(widget.model);
                            }
                          }),
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class DisputeRejectChargeBackTab extends StatefulWidget {
  final DisputeModel disputeModel;

  const DisputeRejectChargeBackTab({Key? key, required this.disputeModel}) : super(key: key);

  @override
  State<DisputeRejectChargeBackTab> createState() => _DisputeRejectChargeBackTabState();
}

class _DisputeRejectChargeBackTabState extends State<DisputeRejectChargeBackTab> {
  String? selectedValue;
  File? file;

  final DisputeController _disputeController = Get.put(DisputeController());

  checkResponse() {
    // print("IGOTSOMETHING: ${_disputeController.isMessage.value}");
    // print("IGOTSOMETHINGCODE: ${_disputeController.isCode.value}");
    // if(_disputeController.isMessage.value.contains("Dispute not found")){
    //   showCSDialog(context, "Dispute not found");
    //   Navigator.pop(context);
    // }else if(_disputeController.isMessage.value.contains("Only a chargeback dispute can be rejected")){
    //   showCSDialog(context, "Only a chargeback dispute can be rejected");
    //   Navigator.pop(context);
    // } else if(_disputeController.isCode.value.isEqual(0)){
    //   showCSDialog(context, "Success");
    //   Navigator.pop(context);
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: ListView(children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Upload Documents",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Text(
                  "You now need to upload further evidence. This could be a proof of delivery, an invoice or some user correspondence."),
            ),
            const Text(
              "Type of proof*",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 10,
            ),
            DropdownButtonFormField2(
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.all(12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(
                    color: Color.fromRGBO(130, 130, 130, 1),
                    width: 0.5,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(
                    color: Color.fromRGBO(130, 130, 130, 1),
                    width: 0.5,
                  ),
                ),
              ),
              isExpanded: true,
              hint: Text(
                'Select a file type',
                style: TextStyle(color: brandColorDark),
              ),
              /*  icon: Icon(
                Icons.arrow_drop_down,
                color: getAppColor(Colors.black45),
              ),
              iconSize: 30,
              style: TextStyle(color: brandColorDark),
              buttonHeight: 50,
              buttonPadding: const EdgeInsets.only(left: 20, right: 10),
              dropdownDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ), */
              items: fileType
                  .map((item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                      ))
                  .toList(),
              validator: (value) {
                if (value == null) {
                  return 'Please select a file type';
                }
                return null;
              },
              onChanged: (value) {
                selectedValue = value.toString();
              },
              onSaved: (value) {
                selectedValue = value.toString();
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: Colors.grey[300]!,
                  strokeWidth: 1,
                  strokeCap: StrokeCap.round,
                  radius: const Radius.circular(10),
                ),
                child: InkWell(
                  onTap: () async {
                    // FilePickerResult? result = await FilePicker.platform.pickFiles(
                    //   type: FileType.image
                    // );
                    // if (result != null) {
                    //   file = File(result.files.single.path!);
                    //   setState(() {

                    //   });
                    // }
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      //   border: Border.all(
                      //       color: Colors.grey[300]!),
                    ),
                    child: Center(
                      child: Text(file == null ? "Click to select file to upload" : file!.path.split('/').last),
                    ),
                  ),
                ),
              ),
            ),
            Obx(
              () => ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: NormalButtonWidget(
                    loading: _disputeController.isLoading.value,
                    buttonText: 'Reject Chargeback',
                    width: double.infinity,
                    radius: 10,
                    onpressed: () {
                      if (selectedValue == null) {
                        DialogHelper.showErroDialog(
                          title: 'Error',
                          description: "Please select a file type",
                        );
                      } else if (file == null) {
                        DialogHelper.showErroDialog(
                          title: 'Error',
                          description: "Please select a file",
                        );
                      } else {
                        _disputeController.rejectDispute(widget.disputeModel, file!, selectedValue.toString());
                      }
                    }),
              ),
            ),
          ],
        ),
      ]),
    );
  }

  checkUpdateSuccess() {
    if (_disputeController.isSuccess.value == true) {
      setState(() {
        _disputeController.isSuccess.value;
        print("NANVTRIGGER: ${_disputeController.isSuccess.value}");
        Navigator.pop(context);
      });
    }
  }
}

showCSDialog(context, String content) {
  return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    backgroundColor: Colors.deepOrange,
    content: Text(content),
  ));
}
