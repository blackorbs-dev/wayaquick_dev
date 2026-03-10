import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/helpers/utils.dart';
import 'package:wayaquick/core/helpers/validator.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/constants/constants.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/model/kyc_request_data.dart';
import 'package:wayaquick/features/kyc/views/account_information.dart';

import '../../../core/helpers/get_storage.dart';
import '../../../constants/dark_mode_helper.dart';

class ContactInformation extends StatefulWidget {
  const ContactInformation({
    Key? key,
  }) : super(key: key);

  @override
  State<ContactInformation> createState() => _ContactInformationState();
}

class _ContactInformationState extends State<ContactInformation> {
  bool receivePayment = false;
  bool submitPayment = false;
  String selectedOption = '';
  int? typeOfIndustry;
  String? industryName;
  String? businessType;

  bool withoutWebsiteChecked = true;
  bool withWebsiteChecked = false;

  String? withWebsiteOption; // For radio button selection (website/app)
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController appController = TextEditingController();
  final TextEditingController _emailAddress = TextEditingController();
  final TextEditingController _businessPhoneNumber = TextEditingController();
  final TextEditingController _country = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _localGovt = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _streetAddress = TextEditingController();
  final TextEditingController _facebookUrl = TextEditingController();

  final _authController = Get.find<WayaQuickAuthController>();
  final TextEditingController _instagramUrl = TextEditingController();
  final TextEditingController _twitterUrl = TextEditingController();
  final TextEditingController _cacNumberCont = TextEditingController();
  final TextEditingController _buzName = TextEditingController();
  final TextEditingController _buzDesc = TextEditingController();

  final _kycController = Get.find<KycController>();
  final _formKey = GlobalKey<FormState>();

  void getDetails() {
    _kycController.getBusinessKYC(onsuccess: () {
      assignDetails();
    });
  }

  void assignDetails() {
    _buzName.text = _kycController.kyc.businessName ?? '';
    _buzDesc.text = _kycController.kyc.businessDescription ?? '';
    industryName = _kycController.kyc.customBusinessName ?? '';
    businessType = _kycController.kyc.businessType ?? '';
    _cacNumberCont.text = _kycController.kyc.businessRegistrationNumber ?? '';
    _emailAddress.text = _kycController.kyc.businessEmail ?? '';
    _businessPhoneNumber.text = _kycController.kyc.businessPhoneNumber ?? '';
    _country.text = _kycController.kyc.country ?? '';
    _state.text = _kycController.kyc.state ?? '';
    _localGovt.text = _kycController.kyc.lga ?? '';
    _city.text = _kycController.kyc.city ?? '';
    appController.text = _kycController.kyc.appLink ?? '';
    _streetAddress.text = _kycController.kyc.streetAddress ?? '';
    _facebookUrl.text = _kycController.kyc.facebookUrl ?? '';
    _instagramUrl.text = _kycController.kyc.instagramUrl ?? '';
    _twitterUrl.text = _kycController.kyc.twitterUrl ?? '';
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getDetails();
    });
    super.initState();
  }

  @override
  void dispose() {
    _buzName.dispose();
    _buzDesc.dispose();
    _cacNumberCont.dispose();
    _emailAddress.dispose();
    _businessPhoneNumber.dispose();
    _country.dispose();
    _state.dispose();
    _localGovt.dispose();
    _city.dispose();
    _streetAddress.dispose();
    _facebookUrl.dispose();
    _instagramUrl.dispose();
    _twitterUrl.dispose();
    websiteController.dispose();
    appController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _kycontroller = Get.find<KycController>();
    ScreenUtil.init(context);
    return Obx(
      () => BlurryModalProgressHUD(
        inAsyncCall: _kycontroller.isLoading.value,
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
              children: [
                Padding(
                  padding: const EdgeInsets.all(5),
                  child: Form(
                    key: _formKey,
                     child: AbsorbPointer(
    absorbing: _kycController.kyc.approvalStatus == 'PENDING' ||
               _kycController.kyc.approvalStatus == 'APPROVED',
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '3 of 5 complete',
                              style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Step 3/5',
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
                          currentStep: 3,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Business Information',
                                style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'We need a few more details about you and your business to give you the best service',
                                style: TextStyle(
                                    color: getAppColor(
                                      Colors.grey,
                                    ),
                                    fontSize: 13),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _buzName,
                                hintText: 'Pentagon',
                                labelText: 'Business Name ',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Business Name is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _buzDesc,
                                hintText: 'Specialized in software deevelopmemnt',
                                labelText: 'Business Description ',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Description is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              fieldLabel('Type of Industry', true),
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
                                  'Select Industry',
                                  style: TextStyle(color: brandColorDark),
                                ),
                                /*   icon: Icon(
                                  Icons.arrow_drop_down,
                                  color: getAppColor(Colors.black45),
                                ),
                                iconSize: 30,
                                style: TextStyle(color: brandColorDark),
                                buttonHeight: 50,
                                buttonPadding: const EdgeInsets.only(left: 0, right: 10),
                                dropdownDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),

                                ), */

                                //   ),
                                // value: industryName,

                                items: _kycController.industryTypeList
                                    .map((industryItem) => DropdownMenuItem<dynamic>(
                                          value: industryItem.name,
                                          child: Text(
                                            industryItem.name.toString(),
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                validator: (value) {
                                  if (value == null) {
                                    return 'Please select type of industry';
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  industryName = value;
                                  typeOfIndustry = _kycController.industryTypeList
                                      .firstWhere((industryModel) => industryModel.name == value)
                                      .id;
                                },
                                onSaved: (value) {
                                  industryName = value;
                                  typeOfIndustry = _kycController.industryTypeList
                                      .firstWhere((industryModel) => industryModel.name == value)
                                      .id;
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              fieldLabel('Type of Business', true),
                              const SizedBox(
                                height: 8,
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
                                  'Select Business',
                                  style: TextStyle(color: brandColorDark),
                                ),
                                /*   icon: Icon(
                                  Icons.arrow_drop_down,
                                  color: getAppColor(Colors.black45),
                                ),
                                iconSize: 30,
                                style: TextStyle(color: brandColorDark),
                                buttonHeight: 50,
                                buttonPadding: const EdgeInsets.only(left: 0, right: 10),
                                dropdownDecoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),

                                ), */
                                //value: businessType,

                                //   ),
                                value: businessType,

                                items: typeOfBusiness
                                    .map((item) => DropdownMenuItem<String>(
                                          value: item,
                                          child: Text(
                                            item,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ))
                                    .toList(),
                                validator: (value) {
                                  if (value == null) {
                                    return 'Please select type of business';
                                  }
                                  return null;
                                },
                                onChanged: (value) {
                                  _kycController.kyc.businessType = value;
                                  businessType = value;
                                },
                                onSaved: (value) {
                                  businessType = value.toString();
                                },
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              LabelTextFormField(
                                controller: _cacNumberCont,
                                maxLength: 7,
                                hintText: '505040689244',
                                labelText: 'CAC Number',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return null;
                                  } else if (value!.length < 4) {
                                    return 'Input can\'t be less than 4 characters ';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                keyboardType: TextInputType.number,
                                maxLength: 11,
                                controller: _businessPhoneNumber,
                                hintText: '',
                                labelText: 'Business Phone Number ',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return null;
                                  } else if (value!.length != 11) {
                                    return 'Input is not 11 characters';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Text(
                                'Office Address',
                                style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _country,
                                hintText: 'Country ',
                                labelText: 'Country ',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Country is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _state,
                                hintText: 'State',
                                labelText: 'State',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'State is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _localGovt,
                                hintText: 'Local Government Area',
                                labelText: 'Local Government Area',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Local Govt. is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _city,
                                hintText: '',
                                labelText: 'City',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'City is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              LabelTextFormField(
                                controller: _streetAddress,
                                hintText: '',
                                labelText: 'Street Address',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                                validator: (value) {
                                  if (value == '') {
                                    return 'Street address is required!';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              fieldLabel('How you wish to accept payment', false),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Without Website/App
                                  _buildCheckboxWithTitle(
                                    title: "Without Website/App",
                                    value: withoutWebsiteChecked,
                                    onChanged: (value) {
                                      setState(() => withoutWebsiteChecked = value!);
                                      withWebsiteChecked = false;
                                    },
                                  ),
                                  if (withoutWebsiteChecked)
                                    _buildRadioOption(
                                      value: "wayapay_links",
                                      groupValue: "wayapay_links",
                                      title:
                                          "Receive payments from your customers in under 5 minutes using Wayapay's Payment Links.",
                                      onChanged: (_) {},
                                    ),

                                  _buildRadioOption(
                                      value: "submit_later",
                                      groupValue: "disabled",
                                      title:
                                          "You can submit your website/app anytime later if you wish to use it to accept payments.",
                                      onChanged: (_) {},
                                      enabled: false),

                                  const SizedBox(height: 16),

                                  // With Website/App
                                  _buildCheckboxWithTitle(
                                    title: "With Website/App",
                                    value: withWebsiteChecked,
                                    onChanged: (value) {
                                      setState(() => withWebsiteChecked = value!);
                                      withoutWebsiteChecked = false;
                                    },
                                  ),
                                  if (withWebsiteChecked)
                                    Column(
                                      children: [
                                        _buildRadioOption(
                                          value: "website",
                                          groupValue: withWebsiteOption,
                                          title: "Accept payment on website",
                                          onChanged: (value) {
                                            setState(() => withWebsiteOption = value as String);
                                          },
                                        ),
                                        if (withWebsiteOption == "website")
                                          _buildTextField(
                                            hint: "Enter website link",
                                            controller: websiteController,
                                          ),
                                        _buildRadioOption(
                                          value: "app",
                                          groupValue: withWebsiteOption,
                                          title: "Accept payment on App",
                                          onChanged: (value) {
                                            setState(() => withWebsiteOption = value as String);
                                          },
                                        ),
                                        if (withWebsiteOption == "app")
                                          _buildTextField(
                                            hint: "Enter app link",
                                            controller: appController,
                                          ),
                                      ],
                                    ),

                                  const SizedBox(height: 16),
                                  // Verification Note
                                  const Text(
                                    "We need to verify your website/app to provide you the live API keys. It should contain:",
                                    style: TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  _buildVerificationList(),
                                ],
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                'Social Media URL',
                                style: TextStyle(color: getAppColor(Colors.black), fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [fieldLabel('Facebook', false), const Text('(optional)')],
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              LabelTextFormField(
                                controller: _facebookUrl,
                                hintText: 'https:/www.facebook.com',
                                validator: (data) => Validator.validateWebsite(data!),
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Row(
                                children: [fieldLabel('Instagram', false), const Text('(optional)')],
                              ),
                              const SizedBox(
                                height: 4,
                              ),
                              LabelTextFormField(
                                controller: _instagramUrl,
                                hintText: 'https:/www.instagram.com',
                                validator: (data) => Validator.validateWebsite(data!),
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Row(
                                children: [fieldLabel('Twitter', false), const Text('(optional)')],
                              ),
                              LabelTextFormField(
                                controller: _twitterUrl,
                                validator: (data) => Validator.validateWebsite(data!),
                                hintText: 'https:/www.twitter.com',
                                labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              BtnElevated(
                                  child: const Text('Save & Continue'),
                                  onPressed: _kycController.kyc.approvalStatus == 'PENDING' ||
                                          _kycController.kyc.approvalStatus == 'APPROVED'
                                      ? () {
                                          showSnackBar(
                                              title: 'Info',
                                              content: 'Your KYC Status is ${_kycController.kyc.approvalStatus}');
                                        }
                                      : () {
                                          if (_formKey.currentState!.validate()) {
                                            var merchantId = LocalStorage.getMerchantId();
                                            final payload = KycRequestDto(
                                                merchantId: merchantId,
                                                businessRegistrationType: "INCORPORATED_TRUSTEES",
                                                identificationType: "NATIONAL_ID",
                                                businessAddressProveType: "UTILITY_BILL",
                                                businessName: _buzName.text,
                                                businessDescription: _buzDesc.text,
                                                userBvnNumber: _kycController.kyc.bvnNumber,
                                                userNinNumber: _kycontroller.kyc.ninNumber,
                                                businessType: businessType,
                                                businessAccountName: _authController.merchantBankAccName,
                                                businessAccountNumber: _authController.merchantAccountNumber,
                                                businessAccountProvider: _authController.merchantBank,
                                                businessIndustry: typeOfIndustry,
                                                businessRegistrationNumber: _cacNumberCont.text,
                                                businessPhoneNumber: _businessPhoneNumber.text,
                                                country: _country.text,
                                                state: _state.text,
                                                lga: _localGovt.text,
                                                city: _city.text,
                                                draft: true,
                                                streetAddress: _streetAddress.text,
                                                usePaymentLink: withoutWebsiteChecked,
                                                facebookUrl: _facebookUrl.text,
                                                instagramUrl: _instagramUrl.text,
                                                twitterUrl: _twitterUrl.text,
                                                websiteLink: websiteController.text,
                                                appLink: appController.text);
                                            // KycModel model = KycModel(
                                            //   businessName: _buzName.text,
                                            //   businessDescription: _buzDesc.text,
                                            //   businessType: businessType,
                                            //   businessIndustry: 0,
                                            //   businessRegistrationNumber: _cacNumberCont.text,
                                            //   state: _state.text,
                                            //   streetAddress: _streetAddress.text,
                                            //   twitterUrl: _twitterUrl.text,
                                            //   facebookUrl: _facebookUrl.text,
                                            //   instagramUrl: _instagramUrl.text,
                                            //   city: _city.text,
                                            //   websiteLink: websiteController.text,
                                            //   appLink: appController.text,
                                            //   usePaymentLink: !withWebsiteChecked,
                                            //   draft: true,
                                            //   country: _country.text,
                                            //   merchantId: merchantId,
                                            //   // businessRegistrationType: "INCORPORATED_COMPANY",
                                            //   lga: _localGovt.text,
                                            //   businessEmail: _emailAddress.text,
                                            //   businessPhoneNumber: _businessPhoneNumber.text,
                                            // );
                                            _kycController.createBusinesskycVm(
                                                data: payload,
                                                onSuccess: () {
                                                  Get.to(() => const AccountInformation());
                                                });

                                            // _kycController.createBusinesskycVm(data: payload, onSuccess: _navigate);
                                          }
                                        }),
                              const SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _navigate() {
    Get.to(() => const AccountInformation());
  }

  Widget _buildCheckboxWithTitle({
    required String title,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
        ),
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildRadioOption({
    required String value,
    required String? groupValue,
    required String title,
    required Function(String?) onChanged,
    bool enabled = true,
  }) {
    return Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Radio<String>(
            value: value,
            groupValue: groupValue,
            onChanged: enabled ? onChanged : null,
          ),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    required TextEditingController controller,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 8.0),
      child: TextFormField(
        controller: controller,
        validator: (data) => Validator.validateWebsite(data!),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(fontWeight: FontWeight.w600),
          border: const OutlineInputBorder(),
          contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        ),
      ),
    );
  }

  Widget _buildVerificationList() {
    const items = [
      "About Us",
      "Contact Us",
      "Pricing",
      "Privacy Policy",
      "Terms & Conditions",
      "Cancellation/Refund Policy",
    ];
    return GridView.builder(
      shrinkWrap: true, // Ensures GridView does not take infinite height
      physics: const NeverScrollableScrollPhysics(), // Prevent scrolling within GridView
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 items per row
        crossAxisSpacing: 3,
        mainAxisSpacing: 1,
        childAspectRatio: 9, // Adjust to control row height
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return Row(
          children: [
            const Icon(Icons.circle, size: 8),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                items[index],
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        );
      },
    );
  }
}
