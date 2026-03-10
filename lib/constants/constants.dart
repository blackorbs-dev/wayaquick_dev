import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/widgets/snack_bar.dart';
import 'package:wayaquick/features/auth/controller/auth_controller.dart';
import 'package:wayaquick/features/auth/views/security.dart';
import 'package:wayaquick/features/help_and_support/views/help_and_support.dart';
// import 'package:wayaquick/app/wayabank/features/onbaording/get_started.dart';
// import 'package:wayagram/app/bindings/wayagram_binding.dart';
// import 'package:wayagram/app/modules/multiplexor/multiplexor.dart';
import 'package:wayaquick/features/homepage/models/navbar_model.dart';
// import 'package:wayapos/features/onboarding/views/get_started_screen.dart'
//     as wayapos;

// import '../features/auth/controller/auth_controller.dart';

final List<String> nigeriaStates = [
  "Abia State",
  "Adamawa State",
  "Akwa Ibom State",
  "Anambra State",
  "Bauchi State",
  "Bayelsa State",
  "Benue State",
  "Borno State",
  "Cross River ",
  "Delta State ",
  "Ebonyi State",
  "Edo State ",
  "Ekiti State",
  "Enugu State",
  "Gombe State",
  "Imo State",
  "Jigawa State",
  "Kaduna State",
  "Kano State",
  "Katsina State",
  "Kebbi State",
  "Kogi State ",
  "Kwara State ",
  "Lagos State ",
  "Nasarawa State",
  "Niger State ",
  "Ogun State ",
  "Ondo State ",
  "Osun State ",
  "Oyo State ",
  "Plateau State",
  "Rivers State ",
  "Sokoto State ",
  "Taraba State ",
  "Yobe State ",
  "Zamfara State"
];

final List<String> channelType = [
  "CARD",
  "WALLET",
  "PAYATTITUDE",
  "QR",
  // "Reference ID"
];

final List<String> settlementType = [
  "Instant",
  "Others",
];

final List<String> paymentStatusType = ["ACTIVE", "INACTIVE"];
final List<String> customerFilterType = ["ACTIVE", "INACTIVE"];

final List<String> customerStatus = [
  "true",
  "false",
];

final List<String> settlementStatusType = [
  "ABANDONED",
  "PENDING",
  "FAILED",
  "SUCCESSFUL",
];

final List<String> disputeType = [
  "CHARGEBACK",
  "FRAUD",
  "AUTHCOMPLAINT",
];

final List<String> transactionType = [
  "DEBIT",
  "CREDIT",
];

final List<String> disputeStatus = [
  "RESPONSE NEEDED",
  "UNDER REVIEW",
  "MERCHANT WON",
  "CUSTOMER WON",
];

final List<String> settlementSchedule = ["DAILY(T+1)", "WEEKLY"];

final List<String> statusType = ["ABANDONED", "PENDING", "FAILED", "SUCCESSFUL", "DECLINED"];

final List<String> periodType = ["All Time", "Today", "This Week", "This Month"];

final List<String> intervalType = [
  "DAILY",
  "WEEKLY",
  "MONTHLY",
  "QUARTERLY",
  "ANNUALLY",
];
final List<String> typeOfIndustries = [
  "Health Care",
  "Entertainment",
  "Real Estate",
  "Lawyer",
  "Hospitality and Tourism",
  "Energy Industry",
  "Computer Village",
  "Agriculture",
  "Test Validation",
];

final List<String> registrationType = [
  "Incorporated Company",
  "Incorporated Trustees",
  "Business name registration",
];

final List<String> proofOfBusiness = ["Utility Bill"];

final List<String> validID = ["INTERNATIONAL_PASSPORT", "NATIONAL_ID", "VOTERS_CARD"];

final List<String> typeOfBusiness = ["REGISTERED_BUSINESS"];

final List<String> fileType = [
  "Signed Invoices (electronic or paper)",
  "Sales Receipts (electronic or paper)",
  "Delivery confirmation document",
  "Service usage times,dates etc",
  "Proof that a digital product was downloaded by the customer"
];

final List<String> businesstype = [
  "Catering and Food",
  "Cakes and Pastries",
  "Event Planning",
  "Music and DJ",
  "Event Courier and Logistics",
  "Health and Skin Care",
  "Fashion",
  "Clothing, Accessories, and Shoes",
  "Makeup",
  "Computer, Accessories, and Services",
  "Babies and Kids",
  "Art, Crafts, and Collectibles",
  "Home and Gardens",
  "Groceries",
  "Transportation",
  "Pharmacy/Hospitals",
  "Aggregator",
  "Agent",
  "Agency banking",
  "Financial institution",
  "Church",
  "Mosque",
  "School",
  "Supermarket",
  "E-Commerce",
  "Consulting",
  "Hairs",
];
final _authController = Get.find<WayaQuickAuthController>();
final introdata = GetStorage();
String token = introdata.read('token');
final List<NavBarModel> navbar = [
  NavBarModel(
      onTap: () {
        openAppOrAppStorePlayStore("ng.wayabank", "https://play.google.com/store/apps/details?id=ng.wayagram",
            "https://apps.apple.com/us/app/wayagram/id6444311693");
        /*  Get.to(
          () => Multiplexor(
              anotherApp: true,
              currentApp: _authController.pubspecPackageName!,
              token: ''),
          // binding: WayagramBinding()
        ); */
      },
      icon: 'wayabank_n',
      text: 'WayaGram',
      subtitle:
          'Discover beautiful places, people, conversations, vendors and clients. Chat and call clients, friends and family'),
  NavBarModel(
      onTap: () {
        openAppOrAppStorePlayStore("ng.wayapos", "https://play.google.com/store/apps/details?id=ng.wayapos&pli=1",
            "https://apps.apple.com/us/app/wayapos/id1658554439");
        //  Get.to(wayapos.GetStartedScreen(
        //               anotherApp: true,
        //               currentAppName: _authController.pubspecPackageName!,
        //               token: token));
      },
      icon: 'wayapay_n',
      text: 'WayaPos',
      subtitle: 'Stay up-to-date with your revenue, payoutsand recent activity on your business.'),
  NavBarModel(
      onTap: () {
        openAppOrAppStorePlayStore("ng.wayabank", "https://play.google.com/store/apps/details?id=ng.wayabank",
            "https://apps.apple.com/us/app/wayabank/id1658552439");
        //  Get.to(GetStartedView(
        //               anotherApp: true,
        //               currentAppName: _authController.pubspecPackageName!,
        //               token: token));
      },
      icon: 'wayabank_nav',
      text: 'WayaBank',
      subtitle: 'Free Internet Banking & Bills Payment'),
  // NavBarModel(
  //     icon: 'refer_n',
  //     text: 'Refer & Earn',
  //     subtitle: 'Get commission when your referral make transaction 5 times'),
  NavBarModel(
      onTap: () {
        Get.to(() => const Security());
      },
      icon: 'security_n',
      text: 'Security',
      subtitle: 'Change Password, Change PIN, etc.'),
  NavBarModel(
      onTap: () {
        Get.to(() => const Support());
      },
      icon: 'help_n',
      text: 'Help & Support',
      subtitle: 'Find answers quickly, Send us a message, Call us directly.'),
  NavBarModel(
      onTap: () {
        WayaSnackBar.launchURL(Get.context!, 'https://wayaquick.com/Terms');
      },
      icon: 'terms_n',
      text: 'Terms and Conditions',
      subtitle: 'View our terms and conditions'),
  NavBarModel(
      onTap: () {
        WayaSnackBar.launchURL(Get.context!, 'https://wayaquick.com/privacy');
      },
      icon: 'privacy_n',
      text: 'Privacy Policy',
      subtitle: 'View our privacy Policy'),
  NavBarModel(
      onTap: () {
        WayaSnackBar.launchURL(Get.context!, 'https://wayalinks.com/about');
      },
      icon: 'privacy_n',
      text: 'About Us',
      subtitle: 'Know more about us'),
  NavBarModel(
      onTap: () {
        WayaSnackBar.launchURL(Get.context!, 'https://wayalinks.com/faq');
      },
      icon: 'help_n',
      text: 'FAQ',
      subtitle: 'Find quick answers to your questions')
];

const String iSRG_X1 = """-----BEGIN CERTIFICATE-----
MIIFazCCA1OgAwIBAgIRAIIQz7DSQONZRGPgu2OCiwAwDQYJKoZIhvcNAQELBQAw
TzELMAkGA1UEBhMCVVMxKTAnBgNVBAoTIEludGVybmV0IFNlY3VyaXR5IFJlc2Vh
cmNoIEdyb3VwMRUwEwYDVQQDEwxJU1JHIFJvb3QgWDEwHhcNMTUwNjA0MTEwNDM4
WhcNMzUwNjA0MTEwNDM4WjBPMQswCQYDVQQGEwJVUzEpMCcGA1UEChMgSW50ZXJu
ZXQgU2VjdXJpdHkgUmVzZWFyY2ggR3JvdXAxFTATBgNVBAMTDElTUkcgUm9vdCBY
MTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAK3oJHP0FDfzm54rVygc
h77ct984kIxuPOZXoHj3dcKi/vVqbvYATyjb3miGbESTtrFj/RQSa78f0uoxmyF+
0TM8ukj13Xnfs7j/EvEhmkvBioZxaUpmZmyPfjxwv60pIgbz5MDmgK7iS4+3mX6U
A5/TR5d8mUgjU+g4rk8Kb4Mu0UlXjIB0ttov0DiNewNwIRt18jA8+o+u3dpjq+sW
T8KOEUt+zwvo/7V3LvSye0rgTBIlDHCNAymg4VMk7BPZ7hm/ELNKjD+Jo2FR3qyH
B5T0Y3HsLuJvW5iB4YlcNHlsdu87kGJ55tukmi8mxdAQ4Q7e2RCOFvu396j3x+UC
B5iPNgiV5+I3lg02dZ77DnKxHZu8A/lJBdiB3QW0KtZB6awBdpUKD9jf1b0SHzUv
KBds0pjBqAlkd25HN7rOrFleaJ1/ctaJxQZBKT5ZPt0m9STJEadao0xAH0ahmbWn
OlFuhjuefXKnEgV4We0+UXgVCwOPjdAvBbI+e0ocS3MFEvzG6uBQE3xDk3SzynTn
jh8BCNAw1FtxNrQHusEwMFxIt4I7mKZ9YIqioymCzLq9gwQbooMDQaHWBfEbwrbw
qHyGO0aoSCqI3Haadr8faqU9GY/rOPNk3sgrDQoo//fb4hVC1CLQJ13hef4Y53CI
rU7m2Ys6xt0nUW7/vGT1M0NPAgMBAAGjQjBAMA4GA1UdDwEB/wQEAwIBBjAPBgNV
HRMBAf8EBTADAQH/MB0GA1UdDgQWBBR5tFnme7bl5AFzgAiIyBpY9umbbjANBgkq
hkiG9w0BAQsFAAOCAgEAVR9YqbyyqFDQDLHYGmkgJykIrGF1XIpu+ILlaS/V9lZL
ubhzEFnTIZd+50xx+7LSYK05qAvqFyFWhfFQDlnrzuBZ6brJFe+GnY+EgPbk6ZGQ
3BebYhtF8GaV0nxvwuo77x/Py9auJ/GpsMiu/X1+mvoiBOv/2X/qkSsisRcOj/KK
NFtY2PwByVS5uCbMiogziUwthDyC3+6WVwW6LLv3xLfHTjuCvjHIInNzktHCgKQ5
ORAzI4JMPJ+GslWYHb4phowim57iaztXOoJwTdwJx4nLCgdNbOhdjsnvzqvHu7Ur
TkXWStAmzOVyyghqpZXjFaH3pO3JLF+l+/+sKAIuvtd7u+Nxe5AW0wdeRlN8NwdC
jNPElpzVmbUq4JUagEiuTDkHzsxHpFKVK7q4+63SM1N95R1NbdWhscdCb+ZAJzVc
oyi3B43njTOQ5yOf+1CceWxG1bQVs5ZufpsMljq4Ui0/1lvh+wjChP4kqKOJ2qxq
4RgqsahDYVvTH9w7jXbyLeiNdd8XM2w9U/t7y0Ff/9yi0GE44Za4rF2LN9d11TPA
mRGunUHBcnWEvgJBQl9nJEiU0Zsnvgc/ubhPgXRR4Xq37Z0j4r7g1SgEEzwxA57d
emyPxgcYxn/eR44/KJ4EBs+lVDR3veyJm+kXQ99b21/+jh5Xos1AnX5iItreGCc=
-----END CERTIFICATE-----""";

Future<void> openAppOrAppStorePlayStore(String packageName, String playStorUrl, String appStoreUrl) async {
  try {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    // Check if the package is installed (pseudo-check)
    if (packageInfo.packageName != packageName) {
      throw Exception('App not installed');
    }
    // Try to launch the app
    final appUrl = 'app://$packageName'; // Replace with the app-specific URL scheme
    if (await canLaunchUrl(Uri.parse(appUrl))) {
      await launchUrl(Uri.parse(appUrl));
    } else {
      throw Exception('Unable to launch app');
    }
  } catch (e) {
    // If the app is not installed, open Play Store
    if (Platform.isAndroid) {
      if (await canLaunchUrl(Uri.parse(playStorUrl))) {
        await launchUrl(Uri.parse(playStorUrl));
      } else {
        throw Exception('Unable to open PlayStore');
      }
    } else {
      if (await canLaunchUrl(Uri.parse(appStoreUrl))) {
        await launchUrl(Uri.parse(appStoreUrl));
      } else {
        throw Exception('Unable to open AppStore');
      }
    }
  }
}
