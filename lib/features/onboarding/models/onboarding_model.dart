class OnBoardingModel {
  final String title;
  final String subtitle;
  final String image;

  OnBoardingModel({
    required this.subtitle,
    required this.title,
    required this.image,
  });
}

List<OnBoardingModel> onboardingContents = [
  OnBoardingModel(
      title: 'Payment Link',
      // image: wayaOnboard1Png,
      image: 'assets/images/onboarding2.png',
      subtitle: 'Send links to your customers to pay you with via card, bank, ussd, wallet, or payAttitude'),
  OnBoardingModel(
      title: 'Digital Banking',
      //image: wayaOnboard2Png,
      image: 'assets/images/onboarding1.png',
      subtitle:
          'Digital Banking personalised for you to store funds safely, receive money, budget spendings, pay bills'),
  // OnBoardingModel(
  //     title: 'Request for Terminal POS',
  //     //image: wayaOnboard3Png,
  //     image: 'assets/images/onboarding3.png',
  //     subtitle:
  //         'Request for Waya Point-of-sale (POS) Terminal Device and start accepting payment at your physical store.'),
  // OnBoardingModel(
  //     title: 'Socialize',
  //     //image: wayaOnboard4Png,
  //     image: 'assets/images/onboarding4.png',
  //     subtitle:
  //         'Connect to the world of millions of people, chat, voice/video call, post, buy or sell product, manage donations, manage events and advertise your products...'),
  OnBoardingModel(
      title: 'Follow your Metrics',
      //image: wayaOnboard5Png,
      image: 'assets/images/onboarding5.png',
      subtitle: 'Stay up-to-date with your revenue, payouts and recent activity on your business.'),
  OnBoardingModel(
      title: 'Safe & Secure',
      //image: wayaOnboard6Png,
      image: 'assets/images/onboarding6.png',
      subtitle: 'Your account & transactions are safe & secure.'),
  OnBoardingModel(
      title: 'Enjoy instant support',
      //image: wayaOnboard7Png,
      image: 'assets/images/onboarding7.png',
      subtitle: 'Search our FAQ for answers to any questions or chat with us'),
];

List<OnBoardingModel> onboardingContent = [
  OnBoardingModel(
      title: 'Payment Link',
      //image: wayaOnboarding0,
      image: 'assets/images/onboarding2.svg',
      subtitle: 'Send links to your customers to pay you via card, bank, ussd, wallet, or payAttitude'),
  OnBoardingModel(
      title: 'Digital Banking',
      //image: wayaOnboarding1,
      image: 'assets/images/onboarding1.svg',
      subtitle:
          'Digital Banking personalised for you to store funds safely, receive money, budget spendings, pay bills'),
  // OnBoardingModel(
  //   title: 'Request for Terminal POS',
  //   //image: wayaOnboarding2,
  //   image: 'assets/images/onboarding3.svg',
  //   subtitle: 'Request for Waya Point-of-sale (POS) Terminal Device and start accepting payment at your physical store.'
  // ),
  // OnBoardingModel(
  //   title: 'Socialize',
  //   //image: wayaOnboarding3,
  //   image: 'assets/images/onboarding4.svg',
  //   subtitle: 'Connect to the world of million people, chat, voice/video call, post, buy or sell product, manage donations, manage events and advertise your products...'
  // ),
  OnBoardingModel(
      title: 'Follow your Metrics',
      //image: wayaOnboarding4,
      image: 'assets/images/onboarding5.svg',
      subtitle: 'Stay up-to-date with your revenue, payouts and recent activity on your business.'),
  OnBoardingModel(
      title: 'Safe & Secure',
      //image: wayaOnboarding5,
      image: 'assets/images/onboarding6.svg',
      subtitle: 'Your account & transactions are safe & secure.'),
  OnBoardingModel(
      title: 'Enjoy instant support',
      //image: wayaOnboarding6,
      image: 'assets/images/onboarding7.svg',
      subtitle: 'Search our FAQ for answers to any questions or chat with us'),
];
