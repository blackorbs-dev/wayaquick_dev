import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wayaquick/core/Theme/app_color.dart';
import 'package:wayaquick/features/kyc2/controller/kyc_controller.dart';
import 'package:wayaquick/features/settings/views/manage_kyc.dart';
import 'package:webview_flutter/webview_flutter.dart';

class KycRedirect extends StatefulWidget {
  const KycRedirect({super.key, required this.url, this.fromDirector = false});
  final String url;
  final bool fromDirector;

  @override
  State<KycRedirect> createState() => _KycRedirectState();
}

class _KycRedirectState extends State<KycRedirect> {
  late final WebViewController controller;
  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            final uri = request.url;

            if (uri.toString() == "https://staging.wayabank.ng/" || uri.toString() == "https://wayabank.ng/") {
              if (widget.fromDirector) {
                Get.back();
              } else {
                Get.off(() => const ManageKYC());
              }
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  bool isLoading = true;
  var loading2 = false.obs;
  final _key = UniqueKey();
  final kyccontroller = Get.find<KYCController>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        if (widget.fromDirector) {
          Get.back();
        } else {
          Get.off(() => const ManageKYC());
        }

        return Future.value(false);
      },
      child: Obx(
        () => BlurryModalProgressHUD(
          inAsyncCall: loading2.value,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text('BVN Verification'),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
            ),
            body: Stack(
              children: <Widget>[
                WebViewWidget(controller: controller),
                isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : const Stack(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
