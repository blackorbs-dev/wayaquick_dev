import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:linear_progress_bar/linear_progress_bar.dart';
import 'package:wayaquick/core/widgets/textform_field.dart';
import 'package:wayaquick/constants/colors.dart';

import '../../../constants/dark_mode_helper.dart';

class SummaryReview extends StatefulWidget {
  const SummaryReview({
    Key? key,
  }) : super(key: key);

  @override
  State<SummaryReview> createState() => _SummaryReviewState();
}

class _SummaryReviewState extends State<SummaryReview> {
  final TextEditingController _legalBusinessName = TextEditingController();
  final TextEditingController _registrationNumber = TextEditingController();
  final TextEditingController _businessDescription = TextEditingController();
  final TextEditingController _typeOfIndustry = TextEditingController();
  final TextEditingController _typeOfBusiness = TextEditingController();
  final TextEditingController _emailAddress = TextEditingController();
  final TextEditingController _businessPhoneNumber = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _lgaController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _streetAddress = TextEditingController();
  final TextEditingController _websiteUrl = TextEditingController();
  final TextEditingController _appUrl = TextEditingController();
  final TextEditingController _facebookUrl = TextEditingController();
  final TextEditingController _instagramUrl = TextEditingController();
  final TextEditingController _twitterUrl = TextEditingController();
  final TextEditingController _accountProvider = TextEditingController();
  final TextEditingController _accountNumber = TextEditingController();
  final TextEditingController _accountName = TextEditingController();
  final TextEditingController _typeOfRegistration = TextEditingController();
  final TextEditingController _taxIdentificationNumber = TextEditingController();
  final TextEditingController _bvnController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Summary Review',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20, color: getAppColor(Colors.white)),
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
                child: Column(
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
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
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Profile Information',
                            style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Legal Business Name',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _legalBusinessName,
                            hintText: 'Rich Creative LTD',
                            readOnly: true,
                            labelstyle: TextStyle(fontWeight: FontWeight.w600, color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Business Description',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _businessDescription,
                            hintText: 'Rich Creative LTD is a word known graphic company',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Type of Industry',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _typeOfIndustry,
                            hintText: 'Rich Creative LTD',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Type of Business',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _typeOfBusiness,
                            hintText: 'Rich Creative LTD',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          const Text(
                            'Contact Information',
                            style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Email Address',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _emailAddress,
                            hintText: 'sunday.daniel@yopmail.com',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Business Phone Number',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            keyboardType: TextInputType.number,
                            maxLength: 11,
                            controller: _businessPhoneNumber,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == '') {
                                return 'Phone number is required!';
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
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            'Country',
                            style: TextStyle(color: getAppColor(Colors.black), fontSize: 12),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _countryController,
                            hintText: 'Nigeria',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'State',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _stateController,
                            hintText: 'Lagos',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Local Government Area',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _lgaController,
                            hintText: 'Kosofe',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'City',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _cityController,
                            hintText: 'Ojota',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Street Address',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _streetAddress,
                            hintText: '5, Ogudu Road',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Website/App Url',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text('Website URL'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _websiteUrl,
                            hintText: 'https://www.facebook.com/richcreativedesign',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text('Mobile URL'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _appUrl,
                            hintText: 'https://www.facebook.com/richcreativedesign',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Social Media URL',
                            style: TextStyle(color: getAppColor(Colors.black)),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text('Facebook'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _facebookUrl,
                            hintText: 'https://www.facebook.com/richcreativedesign',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text('Instagram'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _instagramUrl,
                            hintText: 'https://www.facebook.com/richcreativedesign',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text('Twitter'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _twitterUrl,
                            hintText: 'https://www.facebook.com/richcreativedesign',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            'Account Details',
                            style: TextStyle(color: kPrimaryColor),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text('Account Provider'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _accountProvider,
                            hintText: 'WAYA MICROFINANCE BANK',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text('Account Number'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _accountNumber,
                            hintText: '0980976889',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text('Account Name'),
                          const SizedBox(
                            height: 5,
                          ),
                          LabelTextFormField(
                            controller: _accountName,
                            hintText: '0980976889',
                            readOnly: true,
                            labelstyle: TextStyle(color: getAppColor(Colors.black)),
                            validator: (value) {
                              if (value == null) {
                                return 'Field is required!';
                              } else {
                                return null;
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
