import 'package:get/get.dart';
import 'package:lms_app/features/filter/binding/filter_binding.dart';
import 'package:lms_app/features/home/binding/home_binding.dart';
import 'package:lms_app/features/home/view/home_view.dart';
import 'package:lms_app/features/login/binding/login_binding.dart';
import 'package:lms_app/features/login/view/login_view.dart';
import 'package:lms_app/features/login/view/welcome_back_view.dart';
import 'package:lms_app/features/main/binding/main_binding.dart';
import 'package:lms_app/features/main/view/main_view.dart';
import 'package:lms_app/features/onboarding/binding/onboarding_binding.dart';
import 'package:lms_app/features/onboarding/view/onboarding_view.dart';
import 'package:lms_app/features/role/binding/role_binding.dart';
import 'package:lms_app/features/role/view/role_view.dart';
import 'package:lms_app/features/sign_up/binding/sign_up_binding.dart';
import 'package:lms_app/features/sign_up/view/sign_up_get_started_view.dart';
import 'package:lms_app/features/sign_up/view/sign_up_success_view.dart';
import 'package:lms_app/features/sign_up/view/sign_up_view.dart';
import 'package:lms_app/features/verify_otp/binding/verify_otp_binding.dart';
import 'package:lms_app/features/verify_otp/view/verify_otp_view.dart';
import 'package:lms_app/routes/app_routes/app_routes.dart';
import 'package:lms_app/splash/splash_view.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
    ),
    GetPage(
      name: AppRoutes.onboarding,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.role,
      page: () => RoleView(),
      binding: RoleBinding(),
    ),
    GetPage(
      name: AppRoutes.welcome,
      page: () => WelcomeBackView(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.signUpGetStarted,
      page: () => SignUpGetStartedView(),
    ),
    GetPage(
      name: AppRoutes.signUp,
      page: () => SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: AppRoutes.verifyOtp,
      page: () => VerifyOtpView(),
      binding: VerifyOtpBinding(),
    ),
    GetPage(
      name: AppRoutes.signUpSuccess,
      page: () => SignUpSuccessView(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => MainView(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.filter,
      page: () => HomeView(),
      binding: FilterBinding(),
    ),
  ];
}