import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wayaquick/features/auth/views/login.dart';
import 'package:wayaquick/features/onboarding/views/onboarding_screen.dart';

class Root extends StatelessWidget {
  Root({Key? key}) : super(key: key);
  final introdata = GetStorage();

  @override
  Widget build(BuildContext context) {
    return introdata.read("display")
        ?
        // introdata.read('token') != '' &&
        //         BaseClient.isTokenExpired(introdata.read('token')) == false
        //     ? const BottomBar()
        //     :
        const Login()
        : const OnboardingScreen();
  }
}
