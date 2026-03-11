class AppConstants {
  // App Info
  static const String appName = 'Mano';
  static const String appVersion = '1.0.0';

  // Route Names
  static const String splashRoute = '/';
  static const String signInRoute = '/sign-in';
  static const String signUpRoute = '/sign-up';
  static const String forgotPasswordRoute = '/forgot-password';
  static const String homeRoute = '/home';
  static const String profileRoute = '/profile';

  // Supabase Buckets
  static const String avatarsBucket = 'avatars';
  static const String mediaBucket = 'media';

  // Shared Preferences Keys
  static const String themeKey = 'theme_mode';
  static const String onboardingKey = 'onboarding_completed';

  // Validation
  static const int minPasswordLength = 8;
  static const int maxNameLength = 50;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 600);
}
