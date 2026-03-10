

import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/Theme/app_style.dart';
import 'package:wayaquick/core/helpers/colors.dart';
import 'package:wayaquick/core/helpers/get_storage.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/widgets/bottow_navbar.dart';
import 'package:wayaquick/core/widgets/elevated_btn.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/dark_mode_helper.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';
import 'package:wayaquick/features/kyc2/views/tier4/tier4_cac.dart';

class UploadDocuments extends StatefulWidget {
  const UploadDocuments({
    super.key,
  });

  @override
  State<UploadDocuments> createState() => _UploadDocumentState();
}

class _UploadDocumentState extends State<UploadDocuments> {
  String tinErrorMesssage = '';
  final TextEditingController tinController = TextEditingController();
  final tinForm = GlobalKey<FormState>();
  final cacDirectorForm = GlobalKey<FormState>();

  final directorNinForm = GlobalKey<FormState>();

  final directorPhotForm = GlobalKey<FormState>();
  final idForm = GlobalKey<FormState>();

  final cacCertForm = GlobalKey<FormState>();
  final cacMermatForm = GlobalKey<FormState>();

  final _authController = Get.find<WayaQuickAuthController>();
  final utilityUrlForm = GlobalKey<FormState>();

  final _kycController = Get.find<KycController>();

bool get isReadOnlyKyc =>
    _kycController.kyc.approvalStatus == 'PENDING' ||
    _kycController.kyc.approvalStatus == 'APPROVED';


  KycRequestDto clonePayload = KycRequestDto();
  String? directorPhotoUrl;
  String? idUrl;
  String? directorNinImageUrl;
  String? cacCertificateUrl;
  String? cacMermatUrl;
  String? tin;
  String? utilityUrl;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _kycController.getBusinessKYC(onsuccess: () {});
      _kycController.getDirectorDetails(onSuccess: () {
        assignDeetails();
      });
    });
    // SchedulerBinding.instance.addPostFrameCallback((_) {
    //   _withdrawController.getBanksList();
    //   getDetails();
    // });
    super.initState();
  }

  void assignDeetails() {
     tinController.text = _kycController.kyc.tin ?? '';
    clonePayload = KycRequestDto(
      merchantId: LocalStorage.getMerchantId(),
      directorNinImageUrl: _kycController.directorData.value.directorNinImageUrl,
      memartCertificateUrl: _kycController.kyc.memartCertificateUrl ?? '',
      identificationUrl: _kycController.kyc.identificationUrl ?? '',
      directorPhotoUrl: _kycController.directorData.value.directorPhotoUrl,
      businessAddressProveType: "UTILITY_BILL",
      businessAddressProveUrl: _kycController.kyc.businessAddressProveUrl ?? utilityUrl, // ✅ fallback
      
      draft: true,
      businessType: "REGISTERED_BUSINESS",
      businessRegistrationType: "INCORPORATED_TRUSTEES",
      identificationType: "NATIONAL_ID",
      //businessAddressProveType: "UTILITY_BILL",
      cacItCertificateUrl: _kycController.kyc.cacItCertificateUrl ?? '',
      cacBnCertificateUrl: _kycController.kyc.cacBnCertificateUrl ?? '',
      tin: _kycController.kyc.tin ?? '',
      userBvnNumber: _kycController.kyc.bvnNumber,
      userNinNumber: _kycController.kyc.ninNumber,
      businessEmail: _kycController.kyc.businessEmail,
      websiteLink: _kycController.kyc.websiteLink,
      usePaymentLink: _kycController.kyc.usePaymentLink,
      businessPhoneNumber: _kycController.kyc.businessPhoneNumber,
      country: _kycController.kyc.country,
      state: _kycController.kyc.state,
      lga: _kycController.kyc.lga,
      city: _kycController.kyc.city,
      businessAccountName: _authController.merchantBankAccName,
      businessAccountNumber: _authController.merchantAccountNumber,
      businessAccountProvider: _authController.merchantBank,
      appLink: _kycController.kyc.appLink,
      streetAddress: _kycController.kyc.streetAddress,
      facebookUrl: _kycController.kyc.facebookUrl,
      instagramUrl: _kycController.kyc.instagramUrl,
      twitterUrl: _kycController.kyc.twitterUrl,
      businessRegistrationNumber: _kycController.kyc.businessRegistrationNumber,
      businessName: _kycController.kyc.businessName,
      businessDescription: _kycController.kyc.businessDescription,

    
       directorFirstName: _kycController.kyc.directorFirstName ?? 'a',
directorLastName: _kycController.kyc.directorLastName ?? 'a',

      directorBvnNumber: _kycController.directorData.value.bvnNumber,
      directorNinNumber: _kycController.directorData.value.ninNumber,
      businessIndustry: _kycController.kyc.businessIndustry,
    );
  }

  @override
  void dispose() {
    super.dispose();
    tinController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycController.isLoading.value,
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
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(5),
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '5 of 5 complete',
                          style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Step 5/5',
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
                      currentStep: 5,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                   documentTile(
  title: 'Director\'s NIN Image',
  formKey: directorNinForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.directorData.value.directorNinImageUrl,
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'NIN',
    );

    setState(() {
      directorNinImageUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {},
),

                    const SizedBox(
                      height: 10,
                    ),
                 documentTile(
  title: 'Business utility bill',
  formKey: utilityUrlForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.kyc.businessAddressProveUrl, 
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    // Upload image to backend
    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'UTILITY_BILL',
    );

    // Update local state immediately so UI shows new image
    setState(() {
      utilityUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {}, // Optional if you want a separate upload button
),



                    const SizedBox(
                      height: 10,
                    ),
                   documentTile(
  title: 'Director\'s Photo',
  formKey: directorPhotForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.directorData.value.directorPhotoUrl,
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'PHOTO',
    );

    setState(() {
      directorPhotoUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {},
),

                    const SizedBox(
                      height: 10,
                    ),
                   documentTile(
  title: 'Account holder Photo',
  formKey: idForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.kyc.identificationUrl,
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'PHOTO',
    );

    setState(() {
      idUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {},
),

                    const SizedBox(
                      height: 10,
                    ),
                  documentTile(
  title: 'CAC Certificate',
  formKey: cacCertForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.kyc.cacItCertificateUrl,
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'CAC_CERTIFICATE',
    );

    setState(() {
      cacCertificateUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {},
),

                    const SizedBox(
                      height: 10,
                    ),
                    documentForm(
                      formKey: tinForm,
                      allowManualUpload: false,
                      status: _kycController.kyc.approvalStatus ?? 'INIT',
                      title: '',
                      onChanged: (value) async {
                        setState(() {
                          tin = value;
                        });
                      },
                      validator: (imageFile) {
                        return null;
                      },
                      onUploadPressed: () {},
                    ),
                    const SizedBox(
                      height: 10,
                    ),
//                   documentTile(
//   title: 'CAC Director\'s Document',
//   formKey: cacDirectorForm,
//   status: _kycController.kyc.approvalStatus ?? 'INIT',
//   imageUrl: _kycController.kyc.cacBnCertificateUrl,
//   allowManualUpload: !isReadOnlyKyc,
//   onChanged: (value) async {
//     if (isReadOnlyKyc) return;

//     final imageUrl = await _kycController.uploadImage(
//       value,
//       documentType: 'CAC_DIRECTOR',
//     );
//   },
//   validator: (_) => null,
//   onUploadPressed: () {},
// ),

                    const SizedBox(
                      height: 10,
                    ),
                  documentTile(
  title: 'CAC Mermat',
  formKey: cacMermatForm,
  status: _kycController.kyc.approvalStatus ?? 'INIT',
  imageUrl: _kycController.kyc.memartCertificateUrl, // 👈 backend URL
  allowManualUpload: !isReadOnlyKyc,
  onChanged: (value) async {
    if (isReadOnlyKyc) return;

    final imageUrl = await _kycController.uploadImage(
      value,
      documentType: 'cac_MERMAT',
    );
    setState(() {
      cacMermatUrl = imageUrl;
    });
  },
  validator: (_) => null,
  onUploadPressed: () {},
),

                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: BtnElevated(
                            onPressed: () {
                              debugPrint(clonePayload.toJson().toString());

                              doSaving();
                            },
                            child: const Text('Save'),
                          ),
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        _kycController.kyc.approvalStatus == 'PENDING' ||
                                _kycController.kyc.approvalStatus == 'APPROVED'
                            ? const SizedBox.shrink()
                            : Expanded(
                                child: BtnElevated(
                                  onPressed: () {
                                    doSaving();
                                    debugPrint(clonePayload.toJson().toString());

                                    clonePayload.getValues();
                                    if (clonePayload.isValid()) {
                                      
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return Dialog(
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Text(
                                                      'Notice!!',
                                                      style: AppTextStyles.bodyLg
                                                          .copyWith(color: Colors.black, fontWeight: FontWeight.w700),
                                                    ),
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    const Text(
                                                      'Are you sure you want to submit? Please note that resubmission will not be possible.',
                                                      textAlign: TextAlign.center,
                                                    ),
                                                    const SizedBox(
                                                      height: 10,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: BtnElevated(
                                                              child: const Text('Cancel'),
                                                              onPressed: () {
                                                                Get.back();
                                                              }),
                                                        ),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        Expanded(
                                                          child: BtnElevated(
                                                              child: const Text('Proceed'),
                                                              onPressed: () {
                                                                Get.back();
                                                                _kycController.submitKyc(onSuccess: () {
                                                                  if (clonePayload.memartCertificateUrl == null) {
  showSnackBar(content: 'CAC Mermat is required');
  return;
}

if (clonePayload.directorFirstName == null || clonePayload.directorLastName == null) {
  showSnackBar(content: 'Director details incomplete');
  return;
}

                                                                  showSnackBar(
                                                                      title: 'Success', content: 'Kyc Completed');
                                                                  Future.delayed(const Duration(seconds: 2), () {
                                                                    Get.offAll(() => const BottomBar());
                                                                  });
                                                                });
                                                              }),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            );
                                          });
                                    } else {
                                      showSnackBar(content: 'Please complete preceeding steps verification');
                                    }
                                  },
                                  child: const Text('Submit'),
                                ),
                              ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget documentForm(
      {title,
      bool allowManualUpload = true,
      required GlobalKey<FormState> formKey,
      required String status,
      required Function(String)? onChanged,
      required Function() onUploadPressed,
      // required String? Function(File?)? validator
      required String? Function(String?)? validator}) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Taxpayer Identification Number (TIN)',
                style: TextStyle(fontWeight: FontWeight.w400),
              ),
              const SizedBox(
                width: 10,
              ),
              !allowManualUpload
                  ? const SizedBox.shrink()
                  : Text(
                      'Status - $status',
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                    )
            ],
          ),
          const SizedBox(
            height: 8,
          ),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 42, // Fixed height
                    width: !allowManualUpload ? Get.width * 0.8 : 155, // Fixed
                    child: TextFormField(
  controller: tinController,
  readOnly: status == 'PENDING' || status == 'APPROVED', 
  onChanged: (value) {
    tin = value.trim();
  },// ✅ read-only only if status is pending/approved
  style: const TextStyle(fontWeight: FontWeight.w500),
  maxLines: 1,
  decoration: InputDecoration(
    contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.grey),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Colors.grey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(
        color: status == 'PENDING' || status == 'APPROVED' ? Colors.grey : Colors.orange,
      ),
    ),
    hintText: "TIN",
    hintStyle: const TextStyle(fontWeight: FontWeight.w200, color: Color(0xFFB6B3B3)),
  ),
),

                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  tinErrorMesssage.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: Text(
                            tinErrorMesssage,
                            style: const TextStyle(fontSize: 12, color: Colors.red),
                          ),
                        )
                      : const SizedBox.shrink(),
                ],
              ),
              const SizedBox(
                width: 12,
              ),
              !allowManualUpload
                  ? const SizedBox.shrink()
                  : GestureDetector(
                      onTap: onUploadPressed,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        height: 42,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12), border: Border.all(width: 1, color: Colors.grey)),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.system_update_alt,
                              size: 14,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              'Submit',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      ),
                    ),
              const SizedBox(
                width: 10,
              ),
              !allowManualUpload
                  ? const SizedBox.shrink()
                  : Icon(
                      status != 'APPROVED' ? Icons.info_outline_rounded : Icons.check_circle_outline,
                      color: status != 'APPROVED' ? primaryColor : Colors.green,
                    )
            ],
          ),
        ],
      ),
    );
  }

 
  void doSaving() {
  if (_kycController.kyc.approvalStatus == 'PENDING' || _kycController.kyc.approvalStatus == 'APPROVED') {
    showSnackBar(title: 'Info', content: 'Your KYC Status is ${_kycController.kyc.approvalStatus}');
  } else {
    var merchantId = LocalStorage.getMerchantId();
  
    // Grab director's first and last name
    String directorFirst = _kycController.directorData.value.firstName ?? 'dam';
    String directorLast = _kycController.directorData.value.lastName ?? 'dam';

    clonePayload = KycRequestDto(
      
      merchantId: merchantId,
      memartCertificateUrl:
    cacMermatUrl ?? _kycController.kyc.memartCertificateUrl,

cacItCertificateUrl:
    cacCertificateUrl ?? _kycController.kyc.cacItCertificateUrl,

directorPhotoUrl:
    directorPhotoUrl ?? _kycController.directorData.value.directorPhotoUrl,

directorNinImageUrl:
    directorNinImageUrl ?? _kycController.directorData.value.directorNinImageUrl,

identificationUrl:
    idUrl ?? _kycController.kyc.identificationUrl,

businessAddressProveUrl:
    utilityUrl ?? _kycController.kyc.businessAddressProveUrl,

      cacBnCertificateUrl: "",
      draft: true,
      businessType: "REGISTERED_BUSINESS",
      businessRegistrationType: "INCORPORATED_TRUSTEES",
      identificationType: "NATIONAL_ID",
      businessAddressProveType: "UTILITY_BILL",
      tin: (tin?.trim().isNotEmpty == true)
    ? tin!.trim()
    : tinController.text.trim(),

      userBvnNumber: _kycController.kyc.bvnNumber,
      userNinNumber: _kycController.kyc.ninNumber,
     // businessEmail: _kycController.kyc.businessEmail,
      websiteLink: _kycController.kyc.websiteLink,
      usePaymentLink: _kycController.kyc.usePaymentLink,
      businessPhoneNumber: _kycController.kyc.businessPhoneNumber,
      country: _kycController.kyc.country,
      state: _kycController.kyc.state,
      lga: _kycController.kyc.lga,
      city: _kycController.kyc.city,
      streetAddress: _kycController.kyc.streetAddress,
      appLink: _kycController.kyc.appLink,
      facebookUrl: _kycController.kyc.facebookUrl,
      instagramUrl: _kycController.kyc.instagramUrl,
      twitterUrl: _kycController.kyc.twitterUrl,
      businessRegistrationNumber: _kycController.kyc.businessRegistrationNumber,
      businessName: _kycController.kyc.businessName,
      businessDescription: _kycController.kyc.businessDescription,
      
      
     businessLogoUrl: _kycController.kyc.businessLogoUrl,
         // if logo not uploaded
businessNameCertificateUrl: "STATIC_DOC_URL",  // if missing
businessNationality: 'Nigeria',             // or the real value
incorporationCertificateUrl: "STATIC_DOC_URL", // if missing

      // Director
      directorFirstName: directorFirst,
      directorLastName: directorLast,
      directorBvnNumber: _kycController.directorData.value.bvnNumber,
      directorNinNumber: _kycController.directorData.value.ninNumber,
      
      // Use director name for merchant as well
      firstName: directorFirst,  // <--- new
      lastName: directorLast,    // <--- new

      businessIndustry: _kycController.kyc.businessIndustry,
      

      businessEmail: _kycController.kyc.businessEmail ?? '',
businessAccountProvider: _authController.merchantBank ?? '',
businessAccountNumber: _authController.merchantAccountNumber ?? '',
businessAccountName: _authController.merchantBankAccName ?? '',

    );

debugPrint('TIN BEFORE SEND => "${tinController.text}"');
debugPrint('PAYLOAD TIN => "${clonePayload.tin}"');

    _kycController.createBusinesskycVm(
        data: clonePayload,
        onSuccess: () {
          showSnackBar(title: 'Success', content: 'KYC saved successfully.');
        });
  }
}

}
