import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wayaquick/app/router/routes.dart';
import 'package:wayaquick/features/auth/presentation/screens/login_screen.dart';
import 'package:wayaquick/features/auth/presentation/screens/merchant_details_screen.dart';
import 'package:wayaquick/features/auth/presentation/screens/pre_registration_otp_screen.dart';
import 'package:wayaquick/features/auth/presentation/screens/profile_details_screen.dart';
import 'package:wayaquick/features/auth/presentation/screens/profile_update_screen.dart';
import 'package:wayaquick/features/auth/presentation/screens/signup_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter router(Ref ref) {
  return GoRouter(
    initialLocation: Routes.loginV2,
    routes: [
      GoRoute(path: Routes.loginV2, builder: (_, _) => const LoginScreen()),
      GoRoute(path: Routes.signupV2, builder: (_, _) => const SignupScreen()),
      GoRoute(
        path: Routes.preRegistrationOtp,
        builder: (_, _) => const PreRegistrationOtpScreen(),
      ),
      GoRoute(
        path: Routes.profileDetails,
        builder: (_, _) => const ProfileDetailsScreen(),
      ),
      GoRoute(
        path: Routes.profileUpdate,
        builder: (_, _) => const ProfileUpdateScreen(),
      ),
      GoRoute(
        path: Routes.merchantDetails,
        builder: (_, _) => const MerchantDetailsScreen(),
      ),
    ],
  );
}
