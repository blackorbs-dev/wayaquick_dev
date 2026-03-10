import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:wayaquick/core/Theme/app_color.dart';

class PrivacyPolicy extends StatefulWidget {
  const PrivacyPolicy({super.key, required this.mdfilename});
  final String mdfilename;

  @override
  State<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Privacy Policy'),
        foregroundColor: Colors.white,
        elevation: 1,
        backgroundColor: primaryColor,
      ),
      body: Column(
        children: [
          Expanded(
              child: FutureBuilder(
                  future: rootBundle.loadString('assets/${widget.mdfilename}'),

                  builder: (context, AsyncSnapshot snapshot) {
                    if (snapshot.hasData) {
                      return Markdown(data: snapshot.data);
                    }
                    return const Center(child: CircularProgressIndicator());
                  }))
        ],
      ),
    );
  }
}
