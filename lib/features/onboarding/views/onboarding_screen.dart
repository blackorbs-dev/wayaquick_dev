import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/core/helpers/all_config.dart';
import 'package:wayaquick/core/widgets/round_button.dart';
import 'package:wayaquick/constants/colors.dart';
import 'package:wayaquick/features/onboarding/models/onboarding_model.dart';
import 'package:wayaquick/features/onboarding/views/get_started_screen.dart';

import '../../../constants/dark_mode_helper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final introdata = GetStorage();
  int _selectedPageIndex = 0;
  PageController controller = PageController(viewportFraction: 1, keepPage: true);
  @override
  Widget build(BuildContext context) {
    //double screenHeight = MediaQuery.of(context).size.height;
    //double screenWidth = MediaQuery.of(context).size.height;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarColor: getAppColor(AppColors.background),
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: getAppColor(AppColors.background),
          systemNavigationBarIconBrightness: Brightness.dark),
      child: Scaffold(
        backgroundColor: getAppColor(Colors.white),
        body: SafeArea(
            child: Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20, top: 20, bottom: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: GestureDetector(
                  onTap: () {
                    introdata.write("display", true);
                    Get.off(() => const GetStartedScreen());
                  },
                  child: const Text(
                    'Skip',
                    style: TextStyle(color: kOnboardingColor2, fontSize: 18, fontWeight: FontWeight.w400),
                  ),
                ),
              ),
              const SizedBox(
                height: 80,
              ),
              Expanded(
                child: PageView.builder(
                    controller: controller,
                    onPageChanged: (val) {
                      setState(() {
                        _selectedPageIndex = val;
                      });
                    },
                    itemCount: onboardingContent.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          SvgPicture.asset(
                            onboardingContent[index].image,
                            height: 250,
                            width: 250,
                          ),
                          // Container(
                          //    height: 200,
                          //     width: 200,
                          //   decoration: BoxDecoration(
                          //       image: DecorationImage(
                          //           image: AssetImage(
                          //               onboardingContents[index].image),
                          //           scale: 3,
                          //           fit: BoxFit.fill)),
                          // ),
                          // SizedBox(
                          //     height: 250,
                          //     width: 250,
                          //     child: Image(
                          //         image:
                          //             AssetImage(onboardingContents[index].image))
                          //     // child: Image.asset(
                          //     //   onboardingContents[index].image,
                          //     //   fit: BoxFit.cover,
                          //     // ),
                          //     ),
                          const SizedBox(
                            height: 50,
                          ),
                          Text(
                            onboardingContents[index].title,
                            style: const TextStyle(color: kOnboardingColor, fontSize: 18, fontWeight: FontWeight.w700),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            onboardingContents[index].subtitle,
                            style: const TextStyle(
                              color: kOnboardingColor2,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      );
                    }),
              ),
              SizedBox(
                height: 30,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(
                      onboardingContents.length,
                      (index) => Container(
                        margin: const EdgeInsets.only(right: 5),
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _selectedPageIndex == index ? kPrimaryColor : kLightPrimaryColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              RoundedButtonWidget(
                  buttonText: 'Next',
                  width: double.infinity,
                  onpressed: () {
                    if (_selectedPageIndex == onboardingContents.length - 1) {
                      introdata.write("display", true);
                      Get.off(() => const GetStartedScreen());
                    } else {
                      controller.nextPage(duration: const Duration(milliseconds: 100), curve: Curves.easeIn);
                    }
                  })
            ],
          ),
        )),
      ),
    );
  }
}
