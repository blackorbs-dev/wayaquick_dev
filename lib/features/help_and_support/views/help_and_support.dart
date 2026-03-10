import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wayaquick/core/helpers/assets.dart';
import 'package:wayaquick/core/helpers/custom_svg.dart';
import 'package:wayaquick/core/widgets/snack_bar.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../core/Theme/app_color.dart';
import '../../../constants/dark_mode_helper.dart';

class Support extends StatefulWidget {
  const Support({Key? key}) : super(key: key);

  @override
  State<Support> createState() => _SupportState();
}

class _SupportState extends State<Support> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Help & Support'),
        foregroundColor: getAppColor(Colors.white),
        backgroundColor: kPrimaryColor,
        elevation: 0.5,
      ),
      backgroundColor: getAppColor(Colors.white),
      body: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 90,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: supportItems(messageSvg, 'Send us a message', 'Talk to a customer service rep', () {
              WayaSnackBar.launchURL(Get.context!,
                  'https://api.whatsapp.com/send/?phone=2349063059889&text=Hello%20WayaQuick%20Admin%20I%20have%20a%20question%20for%20you.');
            }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 90,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: supportItems(phoneSvg, 'Make a phone call', 'Call Wayaquick from your app', () {
              _makePhoneCall('2349063059889');
            }),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            width: double.infinity,
            height: 90,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: getAppColor(Colors.white)),
            child: supportItems(searchSvg, 'Find answers quickly', 'Search our help center', () {
              WayaSnackBar.launchURL(Get.context!, 'https://staging.wayapay.ng/contact');
            }),
          ),
        ],
      ),
    );
  }

  Widget supportItems(String image, String title, String subtitle, Function() onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        color: getAppColor(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              CustomSvg(assetName: image),
              const SizedBox(
                width: 15,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: getAppColor(Colors.black)),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: getAppColor(Colors.black)),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: AppColors.grayColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Make phone call flutter app
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }
}
