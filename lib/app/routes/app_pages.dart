import 'package:get/get.dart';
import 'package:vibematch/app/routes/app_routes.dart';
import 'package:vibematch/feature/ai_assistant/bindings/ai_assistant_binding.dart';
import 'package:vibematch/feature/ai_assistant/presentation/ai_assistant_view.dart';
import 'package:vibematch/feature/auth/bindings/auth_bindings.dart';
import 'package:vibematch/feature/auth/presentation/forgot_password_view.dart';
import 'package:vibematch/feature/auth/presentation/login_view.dart';
import 'package:vibematch/feature/auth/presentation/email_verification_view.dart';
import 'package:vibematch/feature/auth/presentation/otp_view.dart';
import 'package:vibematch/feature/auth/presentation/signup_view.dart';
import 'package:vibematch/feature/chat/bindings/chat_binding.dart';
import 'package:vibematch/feature/chat/presentation/chat_view.dart';
import 'package:vibematch/feature/compatibility/presentation/compatibility_view.dart';
import 'package:vibematch/feature/home/presentation/home_view.dart';
import 'package:vibematch/feature/notifications/presentation/notifications_view.dart';
import 'package:vibematch/feature/onboarding/bindings/onboarding_binding.dart';
import 'package:vibematch/feature/onboarding/presentation/onboarding_view.dart';
import 'package:vibematch/feature/premium/bindings/premium_binding.dart';
import 'package:vibematch/feature/premium/presentation/premium_view.dart';
import 'package:vibematch/feature/profile/presentation/user_profile_view.dart';
import 'package:vibematch/feature/profile_setup/bindings/profile_setup_binding.dart';
import 'package:vibematch/feature/profile_setup/presentation/profile_setup_view.dart';
import 'package:vibematch/feature/reels/presentation/reels_view.dart';
import 'package:vibematch/feature/settings/bindings/settings_binding.dart';
import 'package:vibematch/feature/settings/presentation/settings_view.dart';
import 'package:vibematch/feature/splash/bindings/splash_binding.dart';
import 'package:vibematch/feature/splash/presentation/splash_view.dart';
import 'package:vibematch/feature/stories/bindings/stories_binding.dart';
import 'package:vibematch/feature/stories/presentation/stories_view.dart';
import 'package:vibematch/feature/swipe/bindings/swipe_binding.dart';
import 'package:vibematch/feature/swipe/presentation/swipe_view.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => const OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: AppRoutes.emailVerification,
      page: () => const EmailVerificationView(),
      binding: EmailVerificationBinding(),
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpView(),
      binding: OtpBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.profileSetup,
      page: () => const ProfileSetupView(),
      binding: ProfileSetupBinding(),
    ),
    GetPage(name: AppRoutes.home, page: () => const HomeView()),
    GetPage(
      name: AppRoutes.swipe,
      page: () => const SwipeView(),
      binding: SwipeBinding(),
    ),
    GetPage(
      name: '${AppRoutes.compatibility}/:userId',
      page: () => const CompatibilityView(),
    ),
    GetPage(
      name: '${AppRoutes.chat}/:chatId',
      page: () => const ChatView(),
      binding: ChatBinding(),
    ),
    GetPage(
      name: AppRoutes.stories,
      page: () => const StoriesView(),
      binding: StoriesBinding(),
    ),
    GetPage(name: AppRoutes.reels, page: () => const ReelsView()),
    GetPage(
      name: AppRoutes.aiAssistant,
      page: () => const AiAssistantView(),
      binding: AiAssistantBinding(),
    ),
    GetPage(name: AppRoutes.notifications, page: () => const NotificationsView()),
    GetPage(
      name: AppRoutes.premium,
      page: () => const PremiumView(),
      binding: PremiumBinding(),
    ),
    GetPage(
      name: '${AppRoutes.profile}/:userId',
      page: () => const UserProfileView(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
  ];
}
