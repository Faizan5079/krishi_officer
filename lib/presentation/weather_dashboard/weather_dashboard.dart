import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';

class WeatherDashboard extends StatelessWidget {
  WeatherDashboard({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> weeklyForecast = [
    {"day": "Mon", "temp": "26°C", "icon": "wb_sunny"},
    {"day": "Tue", "temp": "24°C", "icon": "cloud"},
    {"day": "Wed", "temp": "23°C", "icon": "grain"},
    {"day": "Thu", "temp": "27°C", "icon": "wb_sunny"},
    {"day": "Fri", "temp": "25°C", "icon": "cloud"},
    {"day": "Sat", "temp": "28°C", "icon": "wb_sunny"},
    {"day": "Sun", "temp": "22°C", "icon": "grain"},
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Current Weather Card
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.lightTheme.primaryColor,
                  AppTheme.lightTheme.primaryColor.withOpacity(0.8)
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Jodhpur, Rajasthan",
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 1.h),
                Text("25°C",
                    style: TextStyle(
                        fontSize: 28.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
                Text("Partly Cloudy",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          Text("7 Day Forecast",
              style: AppTheme.lightTheme.textTheme.titleMedium),

          SizedBox(height: 2.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weeklyForecast.map((day) {
              return Column(
                children: [
                  Text(day["day"]),
                  SizedBox(height: 1.h),
                  CustomIconWidget(
                    iconName: day["icon"],
                    color: AppTheme.lightTheme.primaryColor,
                    size: 24,
                  ),
                  SizedBox(height: 1.h),
                  Text(day["temp"]),
                ],
              );
            }).toList(),
          )
        ],
      ),
    );
  }
}