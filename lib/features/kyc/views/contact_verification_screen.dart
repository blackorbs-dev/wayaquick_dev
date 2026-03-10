import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';
import 'package:wayaquick/features/kyc/views/contact_information.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc2/model/userKyc.dart';
import 'package:wayaquick/features/kyc2/views/kyc_tier1_info.dart';
import 'package:wayaquick/features/settings/controller/withdrawal_controller.dart';

import '../../../constants/dark_mode_helper.dart';

class ContactVerification extends StatefulWidget {
  const ContactVerification({
    Key? key,
  }) : super(key: key);

  @override
  State<ContactVerification> createState() => _ContactVerificationState();
}

class _ContactVerificationState extends State<ContactVerification> {
  final TextEditingController _ninController = TextEditingController();
  final TextEditingController _bvnController = TextEditingController();

  final _withdrawController = Get.put(WithdrawalController());

  final _authController = Get.find<WayaQuickAuthController>();
  final _kycController = Get.find<KYCController>();
  final _kycController2 = Get.find<KycController>();

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getDetails();
    });
    super.initState();
  }

  void getDetails() {
    _kycController2.getBusinessKYC(onsuccess: () {
      assignDetails();
    });
  }

  void assignDetails() {
    _ninController.text = (_kycController2.kyc.ninNumber ?? '').toString();
    _bvnController.text = (_kycController2.kyc.bvnNumber ?? '').toString();
  }

  @override
  void dispose() {
    super.dispose();
    _ninController.dispose();
    _bvnController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall:
            _withdrawController.isLoading.value || _kycController.isLoading.value || _kycController2.isLoading.value,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text(
              'Upgrade KYC',
              style:
                  Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
            ),
            foregroundColor: getAppColor(Colors.white),
            backgroundColor: Theme.of(context).primaryColor,
            elevation: 0,
          ),
          body: Padding(
            padding: const EdgeInsets.all(5),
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
                                const SizedBox(
                                  height: 10,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '2 of 5 complete',
                                      style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      'Step 2/5',
                                      style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                LinearProgressBar(
                                  maxSteps: 5,
                                  
                                  progressColor: kPrimaryColor,
                                  backgroundColor: Colors.grey,
                                  currentStep: 2,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Contact Verification',
                                        style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      const Text(
                                        'We need a to verify your details',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      fieldLabel('Account Provider', false),
                                      manageKycTile(
                                        subtitle: 'Phone & Email Verification',
                                        title: getEmailPhoneStatus(),
                                        onpressed: () {
                                          Get.to(KycTier1Info(
                                            isVerified: cacLevel1kyc(),
                                            dailyCount: '0',
                                            dailyLimit: '0',
                                            singleLimit: '0',
                                          ));
                                        },
                                        // isVerified: true
                                        isVerified: isCac ? cacLevel1kyc() : level1Kyc(),
                                      ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      /// 🔒 Disable BVN & NIN when KYC is pending or approved
AbsorbPointer(
  absorbing: _kycController2.kyc.approvalStatus == 'PENDING' ||
             _kycController2.kyc.approvalStatus == 'APPROVED',
  child: Column(
    children: [
      LabelTextFormField(
        controller: _bvnController,
        hintText: '236326266',
        keyboardType: TextInputType.number,
        labelText: 'BVN',
        maxLength: 11,
        labelstyle: TextStyle(
          fontWeight: FontWeight.w600,
          color: getAppColor(Colors.black),
        ),
        validator: (value) {
          if (value == '') {
            return null;
          } else if (value!.length != 11) {
            return 'BVN must be 11 characters';
          }
          return null;
        },
        
      ),

      const SizedBox(height: 4),

      LabelTextFormField(
        controller: _ninController,
        hintText: '2642341775',
        labelText: 'NIN',
        maxLength: 11,
        keyboardType: TextInputType.number,
        labelstyle: TextStyle(
          fontWeight: FontWeight.w600,
          color: getAppColor(Colors.black),
        ),
        validator: (value) {
          if (value == '') {
            return null;
          } else if (value!.length != 11) {
            return 'NIN must be 11 characters';
          }
          return null;
        },
      ),
    ],
  ),
),

                                      // manageKycTile(
                                      //   subtitle: 'BVN Verification',
                                      //   title: _kycController.bvnVerificationStatus,
                                      //   onpressed: _kycController.bvnVerificationStatus == 'INITIATED'
                                      //       ? () {
                                      //           Get.to(() => const BVNVerification());
                                      //         }
                                      //       : () {},
                                      //   // isVerified: true
                                      //   isVerified: isCac ? cacLevel2kyc() : level1Kyc(),
                                      // ),
                                      // const SizedBox(
                                      //   height: 4,
                                      // ),
                                      // manageKycTile(
                                      //   subtitle: 'NIN',
                                      //   title: "Intiated",

                                      //   onpressed: () {
                                      //     showDialog(
                                      //         context: context,
                                      //         builder: (context) {
                                      //           return NINDialog(ninController: _ninController);
                                      //         });
                                      //   },
                                      //   // isVerified: true
                                      //   isVerified: isCac ? cacLevel2kyc() : level1Kyc(),
                                      // ),
                                      const SizedBox(
                                        height: 4,
                                      ),
                                      const SizedBox(
                                        height: 40,
                                      ),
                                      BtnElevated(
                                          child: const Text('Save & Continue'),
                                          onPressed: _kycController2.kyc.approvalStatus == 'PENDING' ||
                                                  _kycController2.kyc.approvalStatus == 'APPROVED'
                                              ? () {
                                                  showSnackBar(
                                                      title: 'Info',
                                                      content:
                                                          'Your KYC Status is ${_kycController2.kyc.approvalStatus}');
                                                }
                                              : () {

                                                 if (_bvnController.text.trim().isEmpty || _ninController.text.trim().isEmpty) {
            showSnackBar(
              title: 'Error',
              content: 'All fields are mandatory',
            );
            return;
          }
                                                  var merchantId = LocalStorage.getMerchantId();

                                                  final payload = KycRequestDto(
                                                      merchantId: merchantId,
                                                      businessIndustry: 1,
                                                      businessType: "REGISTERED_BUSINESS",
                                                      businessRegistrationType: "INCORPORATED_TRUSTEES",
                                                      identificationType: "NATIONAL_ID",
                                                      businessAddressProveType: "UTILITY_BILL",
                                                      userBvnNumber: int.tryParse(_bvnController.text),
                                                      draft: true,
                                                      userNinNumber: int.tryParse(_ninController.text));
                                                  if (_formKey.currentState!.validate()) {
                                                    _kycController2.createBusinesskycVm(
                                                        data: payload,
                                                        onSuccess: () {
                                                          Get.to(() => const ContactInformation());
                                                        });
                                                        
                                                  }
                                                }),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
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

  bool cacLevel2kyc() {
    for (Tier requirement in _kycController.userKycModel?.tier2 ?? []) {
      if (requirement.requirementType == 'BVN' && requirement.status == 'APPROVED') {
        return true;
      }
    }
    return false;
  }

  bool cacLevel1kyc() {
    if (_kycController.phoneVerificationStatus == 'APPROVED' && _kycController.emailVerificationStatus == 'APPROVED') {
      return true;
    } else {
      return false;
    }
  }

  String getEmailPhoneStatus() {
    return '${_kycController.phoneVerificationStatus} & ${_kycController.emailVerificationStatus}';
  }

  bool level1Kyc() {
    if (_kycController.userKycModel == null || _kycController.userKycModel?.tier1[0].status != 'APPROVED') {
      //shoube be false
      return true;
    } else if (_kycController.userKycModel?.tier1[0].status == 'APPROVED') {
      return true;
    } else {
      //shoube be false
      return true;
    }
  }

  bool get isCac => _authController.profileSubscription.cacAccount!;
  Widget manageKycTile(
      {required String title, required String subtitle, required bool isVerified, required Function onpressed}) {
    return GestureDetector(
      onTap: () {
        if (isCac) {
          onpressed();
        } else {
          if (_kycController.userKycModel != null) {
            onpressed();
          }
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Card(
          margin: EdgeInsets.zero,
          color: Colors.white,
          elevation: 0,
          child: ListTile(
            title: Text(
              subtitle,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),
            subtitle: Text(title),
            trailing: isVerified
                ? const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                  )
                : const Icon(Icons.arrow_forward_ios),
          ),
        ),
      ),
    );
  }
}
