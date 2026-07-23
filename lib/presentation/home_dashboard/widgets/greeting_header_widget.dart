import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class GreetingHeaderWidget extends StatelessWidget {
  final String? farmerName;
  final String? weatherSummary;

  const GreetingHeaderWidget({
    Key? key,
    required this.farmerName,
    required this.weatherSummary,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String safeName =
    (farmerName != null && farmerName!.isNotEmpty)
        ? farmerName!
        : "Farmer";

    final String safeWeather =
    (weatherSummary != null && weatherSummary!.isNotEmpty)
        ? weatherSummary!
        : "Clear sky • 32°C";

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.lightTheme.primaryColor,
            AppTheme.lightTheme.primaryColor.withOpacity(0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ================= TOP ROW =================
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, $safeName 👋',
                      style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: Colors.white.withOpacity(0.95),
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      _getGreetingMessageEnglish(),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CustomIconWidget(
                  iconName: _getWeatherIcon(safeWeather),
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),

          SizedBox(height: 1.5.h),

          // ================= WEATHER BOX =================
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: _getWeatherIcon(safeWeather),
                  color: Colors.white,
                  size: 16,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    safeWeather,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.95),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= GREETING BASED ON TIME =================
  String _getGreetingMessageEnglish() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good morning! Ready for today’s farming?";
    } else if (hour < 17) {
      return "Good afternoon! How are the fields today?";
    } else {
      return "Good evening! Hope farming went well today.";
    }
  }

  // ================= WEATHER ICON BASED ON TEXT =================
  String _getWeatherIcon(String weather) {
    final lower = weather.toLowerCase();

    if (lower.contains("rain")) {
      return "umbrella";
    } else if (lower.contains("cloud")) {
      return "cloud";
    } else if (lower.contains("storm")) {
      return "thunderstorm";
    } else {
      return "wb_sunny";
    }
  }
}