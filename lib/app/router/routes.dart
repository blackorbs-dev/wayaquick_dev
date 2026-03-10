abstract class Routes {
  // Core / entry
  static const String splash = '/splash';
  static const String root = '/root';
  static const String bottomBar = '/bottom-bar';
  static const String login = '/login';
  static const String loginV2 = '/auth/login';
  static const String loginTimeout = '/login-timeout';
  static const String loginOtpVerify = '/login-otp-verify';

  // Onboarding
  static const String onboarding = '/onboarding';
  static const String getStarted = '/get-started';
  static const String wayaGetStarted = '/waya-get-started';

  // Auth / account
  static const String signupBusinessOne = '/signup-business-one';
  static const String signupV2 = '/auth/signup';
  static const String preRegistrationOtp = '/auth/pre-registration-otp';
  static const String profileDetails = '/auth/profile-details';
  static const String merchantDetails = '/auth/merchant-details';
  static const String registrationOne = '/registration-one';
  static const String registrationTwo = '/registration-two';
  static const String registrationThree = '/registration-three';
  static const String registrationSuccess = '/registration-success';
  static const String otpSignup = '/otp-signup';
  static const String otpScreen = '/otp-screen';
  static const String authBvnVerification = '/auth-bvn-verification';
  static const String existingUserBvnValidation =
      '/existing-user-bvn-validation';
  static const String emailVerificationModal = '/email-verification-modal';
  static const String forgotPassword = '/forgot-password';
  static const String passwordResetOtp = '/password-reset-otp';
  static const String passwordResetSuccess = '/password-reset-success';
  static const String profileUpdate = '/profile-update';
  static const String profileSuccess = '/profile-success';
  static const String security = '/security';
  static const String manage2FA = '/manage-2fa';
  static const String changePassword = '/change-password';

  // Transaction pin / pin reset
  static const String createPin = '/create-pin';
  static const String verifyPinOtp = '/verify-pin-otp';
  static const String pinCreatedSuccess = '/pin-created-success';
  static const String forgotPin = '/forgot-pin';
  static const String otpForgotPin = '/otp-forgot-pin';
  static const String changePin = '/change-pin';

  // Homepage / notifications
  static const String homepage = '/homepage';
  static const String notificationScreen = '/notification-screen';
  static const String notificationDetails = '/notification-details';

  // KYC v1
  static const String kycSummary = '/kyc-summary';
  static const String profileInformation = '/profile-information';
  static const String contactVerification = '/contact-verification';
  static const String contactInformation = '/contact-information';
  static const String accountInformation = '/account-information';
  static const String uploadDocuments = '/upload-documents';
  static const String summaryReview = '/summary-review';
  static const String bvnVerification = '/bvn-verification';
  static const String ninDialogContent = '/nin-dialog-content';
  static const String kycSuccessful = '/kyc-successful';

  // KYC v2
  static const String manageKyc = '/manage-kyc';
  static const String kycRedirect = '/kyc-redirect';
  static const String kycTier1Info = '/kyc-tier1-info';
  static const String kycInfo = '/kyc-info';
  static const String kycInfo2 = '/kyc-info2';
  static const String updateBizInfo = '/update-biz-info';
  static const String directorDetail = '/director-detail';
  static const String shareholderDetail = '/shareholder-detail';
  static const String tier3Kyc = '/tier3-kyc';
  static const String passportUpload = '/passport-upload';
  static const String utilityBillUpload = '/utility-bill-upload';
  static const String otherDocumentUpload = '/other-document-upload';
  static const String ipVcNinUpload = '/ip-vc-nin-upload';
  static const String tier4Kyc = '/tier4-kyc';
  static const String tier4Cac = '/tier4-cac';
  static const String tier4DocumentUpload = '/tier4-document-upload';
  static const String refUpload = '/ref-upload';
  static const String bvnOtp = '/bvn-otp';
  static const String bvnVerificationSuccess = '/bvn-verification-success';
  static const String emailVerification = '/email-verification';
  static const String emailOtp = '/email-otp';
  static const String emailVerificationSuccess = '/email-verification-success';
  static const String phoneVerification = '/phone-verification';
  static const String phoneOtp = '/phone-otp';
  static const String phoneVerificationSuccess = '/phone-verification-success';
  static const String uploadSuccess = '/upload-success';

  // Transactions
  static const String transactionLanding = '/transaction-landing';
  static const String transactions = '/transactions';
  static const String transactionDetails = '/transaction-details';
  static const String transactionCustomersDetails =
      '/transaction-customers-details';
  static const String transactionFilter = '/transaction-filter';
  static const String transactionReceipt = '/transaction-receipt';
  static const String withdrawalHistory = '/withdrawal-history';
  static const String withdrawalDetails = '/withdrawal-details';
  static const String withdrawalSuccess = '/withdrawal-success';

  // Settlements
  static const String settlements = '/settlements';
  static const String settlementDetails = '/settlement-details';
  static const String withdrawal = '/withdrawal';

  // Customers
  static const String customers = '/customers';
  static const String customerDetails = '/customer-details';
  static const String createCustomer = '/create-customer';
  static const String customerSuccess = '/customer-success';

  // Payment links
  static const String paymentLinks = '/payment-links';
  static const String paymentLinkDetails = '/payment-link-details';
  static const String paymentLinkSuccess = '/payment-link-success';
  static const String createOneTimeLink = '/create-one-time-link';
  static const String createSubscriptionLink = '/create-subscription-link';
  static const String recurrentLink = '/recurrent-link';
  static const String settlementTypePayment = '/settlement-type-payment';
  static const String paymentPreference = '/payment-preference';
  static const String createLink = '/create-link';

  // Plans & subscriptions
  static const String planAndSubscription = '/plan-and-subscription';
  static const String plans = '/plans';
  static const String planDetails = '/plan-details';
  static const String createNewPlan = '/create-new-plan';
  static const String planSuccess = '/plan-success';
  static const String planDeleted = '/plan-deleted';
  static const String subscriptions = '/subscriptions';
  static const String subscriptionDetails = '/subscription-details';
  static const String createNewSubscription = '/create-new-subscription';
  static const String subscriptionSuccess = '/subscription-success';
  static const String createPlanSub = '/create-plan-sub';

  // Disputes
  static const String dispute = '/dispute';
  static const String createDispute = '/create-dispute';
  static const String disputeDetails = '/dispute-details';
  static const String disputeResponse = '/dispute-response';

  // Settings & support
  static const String settings = '/settings';
  static const String support = '/support';
  static const String helpAndSupport = '/help-and-support';
  static const String privacyPolicy = '/privacy-policy';
  static const String notificationSetting = '/notification-setting';
  static const String settlementAccount = '/settlement-account';
  static const String createNewAccount = '/create-new-account';
  static const String accountSuccess = '/account-success';

  // Virtual account
  static const String virtualAccountHome = '/virtual-account-home';
  static const String dynamicVirtualAccount = '/dynamic-virtual-account';
  static const String staticVirtualAccount = '/static-virtual-account';

  // Refer
  static const String referral = '/referral';
  static const String referralDetails = '/referral-details';

  // Legal pages
  static const String termsAndConditions = '/terms-and-conditions';
  static const String privacy = '/privacy';
  static const String aboutUs = '/about-us';
}
