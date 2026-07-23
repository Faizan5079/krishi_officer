import 'package:flutter/material.dart';
import '../presentation/ai_chatbot_interface/ai_chatbot_interface.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/weather_alerts_dashboard/weather_alerts_dashboard.dart';
import '../presentation/disease_detection_camera/disease_detection_camera.dart';
import '../presentation/language_selection_onboarding/language_selection_onboarding.dart';
import '../presentation/government_schemes_directory/government_schemes_directory.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String aiChatbotInterface = '/ai-chatbot-interface';
  static const String homeDashboard = '/home-dashboard';
  static const String weatherAlertsDashboard = '/weather-alerts-dashboard';
  static const String diseaseDetectionCamera = '/disease-detection-camera';
  static const String languageSelectionOnboarding =
      '/language-selection-onboarding';
  static const String governmentSchemesDirectory =
      '/government-schemes-directory';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const LanguageSelectionOnboarding(),
    aiChatbotInterface: (context) => AiChatbotInterface(),
    homeDashboard: (context) => const HomeDashboard(),
    weatherAlertsDashboard: (context) => const WeatherAlertsDashboard(),
    diseaseDetectionCamera: (context) => const DiseaseDetectionCamera(),
    languageSelectionOnboarding: (context) =>
    const LanguageSelectionOnboarding(),
    governmentSchemesDirectory: (context) => const GovernmentSchemesDirectory(),
    // TODO: Add your other routes here
  };
}