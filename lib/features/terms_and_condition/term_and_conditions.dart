import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../../constants/dark_mode_helper.dart';

class TermsAndCondition extends StatefulWidget {
  const TermsAndCondition({Key? key}) : super(key: key);

  @override
  State<TermsAndCondition> createState() => _TermsAndConditionState();
}

class _TermsAndConditionState extends State<TermsAndCondition> {
  bool terms = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        centerTitle: true,
        title: Text(
          'Terms and Conditions',
          style: Theme.of(context)
              .appBarTheme
              .titleTextStyle
              ?.copyWith(color: getAppColor(Colors.black)),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(15),
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'As the complexity of apps vary, the terms you include in your agreement will vary as well. Let’s look at the standard terms and conditions agreements for three categories of apps:',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              const Text('1. Simple apps'),
              Text(
                'These apps have a simple function and are easy to use, such as clock or dictionary apps. Common clauses for simple mobile apps include:',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              Text(
                'Ownership of content \n Right to change the app at any time\n Prohibited uses\nWarranty and liability disclaimers\nRight to terminate user accounts',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              const Text('2. Software as a Service Apps'),
              const SizedBox(height: 10),
              Text(
                'These apps are more complex because they rely on an external cloud to bring their service to users, such as Google Docs or Instagram.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              Text(
                'Because these apps are often content-sharing platforms, SaaS terms and conditions commonly include a clause addressing user-generated content.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              Text(
                'Your terms and conditions should go over ownership rights and rules for user-generated content. For example:',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                textAlign: TextAlign.justify,
              ),
              const SizedBox(height: 15),
              Text(
                'Users maintain ownership of the content they create \nApp owner can restrict abusive behavior\nApp owner can delete inappropriate user-generated content\nApp owner can terminate users’ accounts for violations of the terms of use',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Checkbox(
                      value: terms,
                      onChanged: (bool? val) {
                        setState(() {
                          terms = val!;
                        });
                      }),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    child: RichText(
                      textAlign: TextAlign.justify,
                      text: const TextSpan(
                        text:
                            'Creating an account means you’ve accepted our Terms of Service',
                        style:
                            TextStyle(color: kOnboardingColor2, fontSize: 11),
                        children: <TextSpan>[
                          TextSpan(
                              text: ' Wayapay Privacy Policy',
                              style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: kPrimaryColor,
                                  fontSize: 11))
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
