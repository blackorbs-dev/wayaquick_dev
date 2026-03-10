import 'package:blurry_modal_progress_hud/blurry_modal_progress_hud.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../core/Theme/app_color.dart';


class TicketSupport extends StatefulWidget {
  const TicketSupport({super.key});

  @override
  State<TicketSupport> createState() => _TicketSupportState();
}

class _TicketSupportState extends State<TicketSupport> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            setState(() {
              isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            final uri = request.url;

            if (uri.toString() == "https://ibank.staging.wayabank.ng/ticket" ||
                uri.toString() == "https://ibank.wayabank.ng/ticket") {
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse("https://forms.zohopublic.com/wayabank/form/ComplaintTicketingForm/formperma/ut_-h9uwYeIcgRv0goP-ZanRBHFZwWP9_udhzLdUUKI?zf_rszfm=1%27"));
  }

  var loading2 = false.obs;
  bool isLoading = true;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Future.value(false);
      },
      child: Obx(
            () => BlurryModalProgressHUD(
          inAsyncCall: loading2.value,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: false,
              title: const Text('Complaint Ticket'),
              foregroundColor: Colors.white,
              elevation: 1,
              backgroundColor: primaryColor,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                color: Colors.white,
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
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
