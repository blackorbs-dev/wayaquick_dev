// ignore_for_file: avoid_print, unused_field, use_build_context_synchronously

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/network/base_client.dart';
import 'package:wayaquick/core/network/base_controller.dart';
import 'package:wayaquick/core/network/dialog_help.dart';
import 'package:wayaquick/core/widgets/custom_text_field.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';

class ExistingUserBvnValidationSheet extends StatefulWidget {
  const ExistingUserBvnValidationSheet({
    super.key,
  });

  @override
  State<ExistingUserBvnValidationSheet> createState() => _ExistingUserBvnValidationSheetState();
}

class _ExistingUserBvnValidationSheetState extends State<ExistingUserBvnValidationSheet> with BaseController {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  FocusNode focusNode = FocusNode();
  final _authController = Get.find<WayaQuickAuthController>();
  final bvnController = TextEditingController();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.requestFocus();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(_authController.noAuthData.read('userIdNoAuth'));
    return Container(
      height: Get.height * 0.75,
      padding: const EdgeInsets.only(
        bottom: 0, // Adjust for keyboard
        left: 20,
        top: 20,
        right: 20,
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(color: Colors.grey.withOpacity(.5), borderRadius: BorderRadius.circular(5)),
          ),
          const Gap(20),
          Text("Verify Your BVN",
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .displayMedium!
                  .copyWith(fontWeight: FontWeight.bold, color: Colors.black)),
          const Gap(20),
          const Text(
            "Secure your WayaBank account and unlock full access by verifying your BVN.",
            textAlign: TextAlign.center,
          ),
          Form(
            key: _formKey,
            child: CustomTextField(
              // focusNode: focusNode,
              textController: bvnController,
              showTopLabel: true,
              maxLength: 11,
              topLabelText: "BVN",
              validator: (val) {
                if (val!.isEmpty) {
                  return 'BVN cannot be empty';
                }
                return null;
              },
              keyboardType: TextInputType.emailAddress,
            ),
          ),
          Obx(
            () => BtnElevated(
                child: _authController.isLoading.value
                    ? const SizedBox(
                        height: 15,
                        width: 15,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text('Verify  BVN'),
                onPressed: () async {
                  _authController.simulateLoading();
                  String? userId = GetStorage().read('userIdNoAuth');
                  if (_formKey.currentState!.validate()) {
                    try {
                      Dio dio = Dio();
                      final response = await dio.post('$url/kyc-servicev2/no-auth/validate-bvn',
                          data: jsonEncode(
                            {'userId': int.parse(userId ?? '0'), 'bvn': bvnController.text},
                          ));
                      print(response.data['status']);
                      //  final response = await _authController.validateExistingUsersBvn(bvn: bvnController.text);
                      if (response.data['status'] && context.mounted) {
                        _authController.stopLoadingSimulation();
                        Navigator.pop(context);
                      } else {
                        _authController.stopLoadingSimulation();
                        DialogHelper.showErroDialog(description: response.data['message']);
                      }
                    } catch (e) {
                      _authController.stopLoadingSimulation();
                      showSnackBar(content: 'Something went wrong');
                    }
                  }
                }),
          )
        ],
      ),
    );
  }
}
