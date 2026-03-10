import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/widgets/flat_button.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';
import 'package:wayaquick/features/kyc/views/kyc_summary.dart';

import '../../../core/widgets/bottow_navbar.dart';
import '../../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';
import '../../auth/controller/auth_controller.dart';
import '../../auth/views/login.dart';

class WayaGetStarted extends StatefulWidget {
  const WayaGetStarted({Key? key}) : super(key: key);

  @override
  State<WayaGetStarted> createState() => _WayaGetStartedState();
}



class _WayaGetStartedState extends State<WayaGetStarted> {
  final introdata = GetStorage();
  final _authController = Get.find<WayaQuickAuthController>();

  final _kycController = Get.put(KycController());

bool checkingKyc = true;



  @override
void initState() {
  super.initState();
  checkKycStatus();
}


Future<void> checkKycStatus() async {
  try {
    await _kycController.getBusinessKYC(
      onsuccess: () {
        final status = _kycController.kyc.approvalStatus;

        // Skip screen if APPROVED OR PENDING
        if (status == 'APPROVED' || status == 'PENDING') {
          Get.offAll(() => const BottomBar());
          return;
        }

        // Otherwise show GetStarted screen
        if (mounted) {
          setState(() => checkingKyc = false);
        }
      },
    );
  } catch (e) {

    /// VERY IMPORTANT
    /// If anything crashes, still stop loading

    if (mounted) {
      setState(() => checkingKyc = false);
    }
  }

  /// EXTRA SAFETY:
  /// If API never called onsuccess

  Future.delayed(const Duration(seconds: 6), () {
    if (mounted && checkingKyc) {
      setState(() => checkingKyc = false);
    }
  });
}




  @override
  Widget build(BuildContext context) {

    if (checkingKyc) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
  
    introdata.write("loggedinbefore", true);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        title: Text('Get Started with Waya',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 15, color: getAppColor(Colors.white), fontWeight: FontWeight.w700)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 10,
              ),
              Text('Welcome to WayaQuick Merchant Dashboard',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(fontSize: 16, color: getAppColor(Colors.black), fontWeight: FontWeight.w700)),
              const SizedBox(
                height: 10,
              ),
              Text(
                'You can explore and experience our products before you activate your account.',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontSize: 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
                textAlign: TextAlign.center,
              ),
              exploreDashboard(),
              const SizedBox(
                height: 5,
              ),
              activateAccount(),
              const SizedBox(
                height: 5,
              ),
              contact(),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {
                  Get.off(() => const BottomBar());
                },
                child: Text('Go to Dashboard',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 16, color: kPrimaryColor)),
              )
            ],
          ),
        ),
      ),
    );
  }


  Widget exploreDashboard() {
    return Container(
      width: double.infinity,
      height: 150,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          width: 1.5,
          color: const Color.fromRGBO(230, 230, 230, 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            'assets/images/explore.svg',
            width: 35,
            height: 35,
          ),
          Text(
            'You can do a quick walkthrough of WayaQuick and how it can help your business by exploring the dashboard.',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 35,
            width: Get.width * 0.5,
            child: Flatbutton(
              text: 'Explore Dashboard',
              // textStyle: const TextStyle(fontSize: 14),
              onpressed: () {
                Get.off(() => const BottomBar());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget activateAccount() {
    return Container(
      width: double.infinity,
      height: 150,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          width: 1.5,
          color: const Color.fromRGBO(230, 230, 230, 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            'assets/images/activate.svg',
            width: 35,
            height: 35,
          ),
          Text(
            'Submit a few KYC details to start accepting payments and receive settlement in your account',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 35,
            width: Get.width * 0.5,
            child: Flatbutton(
              text: 'Activate Account',
              onpressed: () {
                // wfwfe
                //  Get.to(const ProfileInformation());

                Get.to(() => const KycSummary());
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget contact() {
    return Container(
      width: double.infinity,
      height: 150,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(
          width: 1.5,
          color: const Color.fromRGBO(230, 230, 230, 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            'assets/images/help.svg',
            width: 35,
            height: 35,
          ),
          Text(
            'Find answers to questions you might have or get in touch.',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 14, color: getAppColor(Colors.black), fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 35,
            width: Get.width * 0.5,
            child: Flatbutton(
              text: 'Contact for help',
              onpressed: () {
                Get.bottomSheet(
                    SupportBottomSheet(
                      onFirstTap: () {
                        String? id = introdata.read('userId');
                        if (id != null) {
                          Freshchat.identifyUser(externalId: id);
                        }
                        Freshchat.showConversations();
                      },
                      onSecondTap: () async {
                        var phone = "tel:+23413300359";
                        Uri uri = Uri.parse(phone);
                        if (await canLaunchUrl(uri)) {
                          launchUrl(uri);
                        }
                      },
                      onThirdTap: () {
                        const url = "https://wayalinks.freshdesk.com/support/home";
                        var encoded = Uri.encodeFull(url);
                        _authController.launchURL(encoded);
                      },
                    ),
                    isScrollControlled: true);
              },
            ),
          ),
        ],
      ),
    );
  }
}
