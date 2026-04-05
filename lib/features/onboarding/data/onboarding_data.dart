import 'package:lms_app/features/onboarding/model/onboarding_model.dart';

class OnboardingData {
  static List<OnboardingModel> getData() {
    return [
      OnboardingModel(
        image: 'assets/images/onboarding1st.png',
        title: 'Discover Top Courses',
        subtitle: 'Explore thousands of courses from expert instructors',
      ),
      OnboardingModel(
        image: 'assets/images/onboarding2nd.png',
        title: 'Learn Anytime, Anywhere',
        subtitle:
        'Access lessons on your schedule and track your progress',
      ),
      OnboardingModel(
        image: 'assets/images/onboarding3rd.png',
        title: 'Teach & Share Your Knowledge',
        subtitle:
        'Create courses, reach students, and earn from your expertise.',
      ),
    ];
  }
}