import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/farmer_profile_form_widget.dart';
import './widgets/language_card_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/welcome_header_widget.dart';

class LanguageSelectionOnboarding extends StatefulWidget {
  const LanguageSelectionOnboarding({Key? key}) : super(key: key);

  @override
  State<LanguageSelectionOnboarding> createState() =>
      _LanguageSelectionOnboardingState();
}

class _LanguageSelectionOnboardingState
    extends State<LanguageSelectionOnboarding> with TickerProviderStateMixin {
  int _currentStep = 0;
  String? _selectedLanguage;
  Map<String, dynamic>? _farmerProfile;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final List<String> _stepLabels = [
    'Language',
    'Profile',
    'Complete',
  ];

  final List<Map<String, dynamic>> _languages = [

    {
      'code': 'en',
      'name': 'English',
      'nativeScript': 'English',
      'sampleText': 'Your farming assistant',
    },
    {
      'code': 'hi',
      'name': 'Hindi',
      'nativeScript': 'हिन्दी',
      'sampleText': 'आपका कृषि सहायक',
    },
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectLanguage(String languageCode) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedLanguage = languageCode;
    });

    // Auto-advance after selection
    Future.delayed(Duration(milliseconds: 500), () {
      _nextStep();
    });
  }

  void _playAudioPronunciation(String languageCode) {
    HapticFeedback.lightImpact();
    // Audio pronunciation would be implemented here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
        Text('Playing pronunciation for ${_getLanguageName(languageCode)}'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  String _getLanguageName(String code) {
    return _languages.firstWhere((lang) => lang['code'] == code)['name'];
  }

  void _nextStep() {
    if (_currentStep < _stepLabels.length - 1) {
      setState(() {
        _currentStep++;
      });
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _onProfileComplete(Map<String, dynamic> profileData) {
    setState(() {
      _farmerProfile = profileData;
      _currentStep = 2;
    });

    _animationController.reset();
    _animationController.forward();

    // Show completion animation and navigate
    Future.delayed(Duration(milliseconds: 1500), () {
      _navigateToHome();
    });
  }

  void _onSkipProfile() {
    setState(() {
      _currentStep = 2;
    });

    _animationController.reset();
    _animationController.forward();

    Future.delayed(Duration(milliseconds: 1000), () {
      _navigateToHome();
    });
  }

  void _navigateToHome() {
    Navigator.pushReplacementNamed(context, '/home-dashboard');
  }

  Widget _buildLanguageSelection() {
    return SingleChildScrollView(
      child: Column(
        children: [
          WelcomeHeaderWidget(
            title: 'Welcome to Digital Krishi Officer',
            subtitle:
            'Choose your preferred language to get started with personalized farming guidance',
            imageUrl:
            'https://images.pexels.com/photos/1595104/pexels-photo-1595104.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
          ),
          SizedBox(height: 4.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Select Your Language',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'You can change this later in settings',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 3.h),
                ..._languages.map((language) {
                  return LanguageCardWidget(
                    languageCode: language['code'],
                    languageName: language['name'],
                    nativeScript: language['nativeScript'],
                    sampleText: language['sampleText'],
                    isSelected: _selectedLanguage == language['code'],
                    onTap: () => _selectLanguage(language['code']),
                    onAudioTap: () => _playAudioPronunciation(language['code']),
                  );
                }).toList(),
                SizedBox(height: 4.h),
                if (_selectedLanguage != null)
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _nextStep,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        backgroundColor: AppTheme.lightTheme.primaryColor,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Continue',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 2.w),
                          CustomIconWidget(
                            iconName: 'arrow_forward',
                            color: Colors.white,
                            size: 5.w,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }

  Widget _buildProfileForm() {
    return SingleChildScrollView(
      child: FarmerProfileFormWidget(
        onProfileComplete: _onProfileComplete,
        onSkip: _onSkipProfile,
      ),
    );
  }

  Widget _buildCompletionScreen() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20.w),
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: 'check_circle',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 20.w,
                ),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Welcome Aboard!',
              style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                color: AppTheme.lightTheme.primaryColor,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              _farmerProfile != null
                  ? 'Your profile has been created successfully. You\'re all set to start your farming journey with AI assistance!'
                  : 'You can complete your profile later. Let\'s start exploring the app!',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.8),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color:
                  AppTheme.lightTheme.primaryColor.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'mic',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 6.w,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Text(
                          'Voice-First Experience',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: AppTheme.lightTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Tap the microphone button anywhere in the app to ask questions in your preferred language',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurface
                          .withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 6.h),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _navigateToHome,
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 2.h),
                  backgroundColor: AppTheme.lightTheme.primaryColor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Start Farming Journey',
                      style:
                      AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    CustomIconWidget(
                      iconName: 'agriculture',
                      color: Colors.white,
                      size: 5.w,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildLanguageSelection();
      case 1:
        return _buildProfileForm();
      case 2:
        return _buildCompletionScreen();
      default:
        return _buildLanguageSelection();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      appBar: _currentStep < 2
          ? AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: _currentStep > 0
            ? IconButton(
          onPressed: _previousStep,
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 6.w,
          ),
        )
            : null,
        actions: [
          if (_currentStep == 0)
            TextButton(
              onPressed: () => _navigateToHome(),
              child: Text(
                'Skip',
                style:
                AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface
                      .withValues(alpha: 0.7),
                ),
              ),
            ),
        ],
      )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            if (_currentStep < 2)
              ProgressIndicatorWidget(
                currentStep: _currentStep,
                totalSteps: _stepLabels.length - 1,
                stepLabels: _stepLabels.sublist(0, _stepLabels.length - 1),
              ),
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: _buildCurrentStep(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
