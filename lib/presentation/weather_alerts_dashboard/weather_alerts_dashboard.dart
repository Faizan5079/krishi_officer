import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/additional_info_widget.dart';
import './widgets/hourly_forecast_widget.dart';
import './widgets/weather_alerts_widget.dart';
import './widgets/weather_header_widget.dart';
import './widgets/weekly_forecast_widget.dart';

class WeatherAlertsDashboard extends StatefulWidget {
  const WeatherAlertsDashboard({Key? key}) : super(key: key);

  @override
  State<WeatherAlertsDashboard> createState() => _WeatherAlertsDashboardState();
}

class _WeatherAlertsDashboardState extends State<WeatherAlertsDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isLoading = false;
  String _selectedLocation = 'Jaipur, Rajasthan';

  // Mock weather data
  final Map<String, dynamic> _currentWeather = {
    'temperature': 28,
    'feelsLike': 32,
    'condition': 'Partly Cloudy',
    'humidity': 75,
    'windSpeed': 12,
    'visibility': 8,
  };

  final List<Map<String, dynamic>> _hourlyForecast = [
    {
      'time': '12 PM',
      'temperature': 28,
      'condition': 'Partly Cloudy',
      'precipitation': 20,
      'farmingActivity': 'ideal',
    },
    {
      'time': '1 PM',
      'temperature': 30,
      'condition': 'Sunny',
      'precipitation': 10,
      'farmingActivity': 'ideal',
    },
    {
      'time': '2 PM',
      'temperature': 32,
      'condition': 'Sunny',
      'precipitation': 5,
      'farmingActivity': 'good',
    },
    {
      'time': '3 PM',
      'temperature': 33,
      'condition': 'Sunny',
      'precipitation': 5,
      'farmingActivity': 'good',
    },
    {
      'time': '4 PM',
      'temperature': 31,
      'condition': 'Partly Cloudy',
      'precipitation': 15,
      'farmingActivity': 'ideal',
    },
    {
      'time': '5 PM',
      'temperature': 29,
      'condition': 'Cloudy',
      'precipitation': 30,
      'farmingActivity': 'good',
    },
    {
      'time': '6 PM',
      'temperature': 27,
      'condition': 'Cloudy',
      'precipitation': 40,
      'farmingActivity': 'avoid',
    },
    {
      'time': '7 PM',
      'temperature': 26,
      'condition': 'Rainy',
      'precipitation': 80,
      'farmingActivity': 'avoid',
    },
  ];

  final List<Map<String, dynamic>> _weeklyForecast = [
    {
      'day': 'Today',
      'date': 'Sep 24',
      'condition': 'Partly Cloudy',
      'highTemp': 33,
      'lowTemp': 24,
      'irrigationNeed': 'Medium',
      'sprayCondition': 'Good',
      'harvestSuitability': 'Excellent',
    },
    {
      'day': 'Tomorrow',
      'date': 'Sep 25',
      'condition': 'Rainy',
      'highTemp': 29,
      'lowTemp': 22,
      'irrigationNeed': 'Low',
      'sprayCondition': 'Poor',
      'harvestSuitability': 'Poor',
    },
    {
      'day': 'Thursday',
      'date': 'Sep 26',
      'condition': 'Thunderstorm',
      'highTemp': 27,
      'lowTemp': 21,
      'irrigationNeed': 'Low',
      'sprayCondition': 'Poor',
      'harvestSuitability': 'Poor',
    },
    {
      'day': 'Friday',
      'date': 'Sep 27',
      'condition': 'Cloudy',
      'highTemp': 30,
      'lowTemp': 23,
      'irrigationNeed': 'Medium',
      'sprayCondition': 'Good',
      'harvestSuitability': 'Good',
    },
    {
      'day': 'Saturday',
      'date': 'Sep 28',
      'condition': 'Sunny',
      'highTemp': 34,
      'lowTemp': 25,
      'irrigationNeed': 'High',
      'sprayCondition': 'Ideal',
      'harvestSuitability': 'Excellent',
    },
    {
      'day': 'Sunday',
      'date': 'Sep 29',
      'condition': 'Sunny',
      'highTemp': 35,
      'lowTemp': 26,
      'irrigationNeed': 'High',
      'sprayCondition': 'Ideal',
      'harvestSuitability': 'Excellent',
    },
    {
      'day': 'Monday',
      'date': 'Sep 30',
      'condition': 'Partly Cloudy',
      'highTemp': 32,
      'lowTemp': 24,
      'irrigationNeed': 'Medium',
      'sprayCondition': 'Good',
      'harvestSuitability': 'Good',
    },
  ];

  final List<Map<String, dynamic>> _weatherAlerts = [
    {
      'type': 'Thunderstorm',
      'severity': 'Warning',
      'title': 'Thunderstorm Warning',
      'description':
      'Severe thunderstorms expected tomorrow evening with heavy rainfall and strong winds. Lightning activity may be dangerous for outdoor work.',
      'time': '2 hours ago',
      'recommendations': [
        'Avoid outdoor farming activities during storm',
        'Secure loose equipment and materials',
        'Ensure proper drainage in fields',
        'Monitor livestock and move to shelter if needed',
        'Postpone spraying and harvesting operations',
      ],
    },
    {
      'type': 'Heavy Rain',
      'severity': 'Advisory',
      'title': 'Heavy Rainfall Advisory',
      'description':
      'Moderate to heavy rainfall expected over the next 48 hours. Total accumulation may reach 50-75mm, which could affect field operations.',
      'time': '4 hours ago',
      'recommendations': [
        'Check and clean drainage systems',
        'Delay irrigation schedules',
        'Protect harvested crops from moisture',
        'Monitor soil moisture levels',
        'Plan indoor maintenance activities',
      ],
    },
  ];

  final Map<String, dynamic> _additionalInfo = {
    'uvIndex': 8,
    'pressure': 1013,
    'soilMoisture': 65,
    'safeWorkingHours': '6 AM - 10 AM, 4 PM - 6 PM',
    'irrigationRecommendation':
    'Based on current soil moisture and upcoming rainfall, reduce irrigation by 30% for the next 3 days. Focus on drainage maintenance instead.',
    'nextIrrigation': 'Friday, Sep 27 at 6:00 AM',
    'yesterday': {
      'temp': 31,
      'rainfall': 5,
    },
    'lastWeek': {
      'avgTemp': 29,
      'totalRainfall': 25,
    },
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _refreshWeatherData() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Weather data updated successfully'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showLocationPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(5.w)),
        ),
        child: Column(
          children: [
            Container(
              width: 12.w,
              height: 1.h,
              margin: EdgeInsets.symmetric(vertical: 2.h),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(1.w),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                'Select Location',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 3.h),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                  children: [
                    'Jaipur, Rajasthan',
                    'Jodhpur, Rajasthan',
                    'Bikaner, Rajasthan',
                    'Udaipur, Rajasthan',
                    'Kota, Rajasthan',
                    'Ajmer, Rajasthan',
                    'Alwar, Rajasthan',
                    'Sri Ganganagar, Rajasthan',
                  ]
                    .map((location) => ListTile(
                  leading: CustomIconWidget(
                    iconName: 'location_on',
                    color: AppTheme.lightTheme.primaryColor,
                    size: 5.w,
                  ),
                  title: Text(location),
                  trailing: _selectedLocation == location
                      ? CustomIconWidget(
                    iconName: 'check',
                    color: AppTheme.lightTheme.primaryColor,
                    size: 5.w,
                  )
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedLocation = location;
                    });
                    Navigator.pop(context);
                    _refreshWeatherData();
                  },
                ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Weather & Alerts'),
        backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 6.w,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _showLocationPicker,
            icon: CustomIconWidget(
              iconName: 'location_on',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
          ),
          IconButton(
            onPressed: _refreshWeatherData,
            icon: _isLoading
                ? SizedBox(
              width: 5.w,
              height: 5.w,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppTheme.lightTheme.primaryColor,
                ),
              ),
            )
                : CustomIconWidget(
              iconName: 'refresh',
              color: AppTheme.lightTheme.primaryColor,
              size: 6.w,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.lightTheme.primaryColor,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppTheme.lightTheme.primaryColor,
          tabs: [
            Tab(
              icon: CustomIconWidget(
                iconName: 'wb_cloudy',
                color: AppTheme.lightTheme.primaryColor,
                size: 5.w,
              ),
              text: 'Weather',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'warning',
                color: AppTheme.lightTheme.primaryColor,
                size: 5.w,
              ),
              text: 'Alerts',
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Weather Tab
          RefreshIndicator(
            onRefresh: _refreshWeatherData,
            color: AppTheme.lightTheme.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: WeatherHeaderWidget(
                      currentWeather: _currentWeather,
                      location: _selectedLocation,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  HourlyForecastWidget(hourlyData: _hourlyForecast),
                  SizedBox(height: 3.h),
                  WeeklyForecastWidget(weeklyData: _weeklyForecast),
                  SizedBox(height: 3.h),
                  AdditionalInfoWidget(additionalData: _additionalInfo),
                  SizedBox(height: 3.h),
                ],
              ),
            ),
          ),
          // Alerts Tab
          RefreshIndicator(
            onRefresh: _refreshWeatherData,
            color: AppTheme.lightTheme.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  WeatherAlertsWidget(alerts: _weatherAlerts),
                  SizedBox(height: 3.h),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
        selectedItemColor: AppTheme.lightTheme.primaryColor,
        unselectedItemColor: Colors.grey,
        currentIndex: 4, // Weather & Alerts tab index
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(
                  context, '/language-selection-onboarding');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/home-dashboard');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/ai-chatbot-interface');
              break;
            case 3:
              Navigator.pushReplacementNamed(
                  context, '/disease-detection-camera');
              break;
            case 4:
            // Current screen - Weather & Alerts
              break;
            case 5:
              Navigator.pushReplacementNamed(
                  context, '/government-schemes-directory');
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'language',
              color: Colors.grey,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'language',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'Language',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'home',
              color: Colors.grey,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'home',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'chat',
              color: Colors.grey,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'chat',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'AI Chat',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'camera_alt',
              color: Colors.grey,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'camera_alt',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'Disease',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'wb_cloudy',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'wb_cloudy',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'Weather',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'account_balance',
              color: Colors.grey,
              size: 5.w,
            ),
            activeIcon: CustomIconWidget(
              iconName: 'account_balance',
              color: AppTheme.lightTheme.primaryColor,
              size: 5.w,
            ),
            label: 'Schemes',
          ),
        ],
      ),
    );
  }
}
