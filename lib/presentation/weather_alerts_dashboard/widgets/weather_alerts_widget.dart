import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class WeatherAlertsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> alerts;

  const WeatherAlertsWidget({
    Key? key,
    required this.alerts,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) {
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 4.w),
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(3.w),
          border: Border.all(
            color: Colors.green.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: 'check_circle',
              color: Colors.green,
              size: 6.w,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'No weather alerts at this time. Conditions are favorable for farming activities.',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: Colors.green.shade700,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Text(
            'Weather Alerts',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(height: 2.h),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          itemCount: alerts.length,
          itemBuilder: (context, index) {
            final alert = alerts[index];
            return Container(
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: _getAlertBackgroundColor(alert['severity'] as String),
                borderRadius: BorderRadius.circular(3.w),
                border: Border.all(
                  color: _getAlertBorderColor(alert['severity'] as String),
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: _getAlertIcon(alert['type'] as String),
                        color: _getAlertIconColor(alert['severity'] as String),
                        size: 6.w,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              alert['title'] as String,
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: _getAlertTextColor(
                                    alert['severity'] as String),
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 0.5.h),
                              decoration: BoxDecoration(
                                color: _getAlertIconColor(
                                    alert['severity'] as String),
                                borderRadius: BorderRadius.circular(1.w),
                              ),
                              child: Text(
                                (alert['severity'] as String).toUpperCase(),
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        alert['time'] as String,
                        style:
                        AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: _getAlertTextColor(alert['severity'] as String)
                              .withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    alert['description'] as String,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: _getAlertTextColor(alert['severity'] as String),
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'lightbulb',
                              color: AppTheme.lightTheme.primaryColor,
                              size: 4.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Recommended Actions',
                              style: AppTheme.lightTheme.textTheme.titleSmall
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.h),
                        ...(alert['recommendations'] as List)
                            .map(
                              (recommendation) => Padding(
                            padding: EdgeInsets.only(bottom: 0.5.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '• ',
                                  style: AppTheme
                                      .lightTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    recommendation as String,
                                    style: AppTheme
                                        .lightTheme.textTheme.bodyMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                            .toList(),
                      ],
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Handle view details action
                          },
                          icon: CustomIconWidget(
                            iconName: 'info',
                            color: Colors.white,
                            size: 4.w,
                          ),
                          label: Text('View Details'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            _getAlertIconColor(alert['severity'] as String),
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                          ),
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Handle emergency contact action
                          },
                          icon: CustomIconWidget(
                            iconName: 'phone',
                            color:
                            _getAlertIconColor(alert['severity'] as String),
                            size: 4.w,
                          ),
                          label: Text('Emergency'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                            _getAlertIconColor(alert['severity'] as String),
                            side: BorderSide(
                              color: _getAlertIconColor(
                                  alert['severity'] as String),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 2.h),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  String _getAlertIcon(String type) {
    switch (type.toLowerCase()) {
      case 'storm':
      case 'thunderstorm':
        return 'flash_on';
      case 'rain':
      case 'heavy rain':
        return 'grain';
      case 'wind':
        return 'air';
      case 'temperature':
      case 'heat':
        return 'thermostat';
      case 'flood':
        return 'flood';
      case 'drought':
        return 'water_drop_outlined';
      default:
        return 'warning';
    }
  }

  Color _getAlertBackgroundColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'red':
        return Colors.red.withValues(alpha: 0.1);
      case 'warning':
      case 'orange':
        return Colors.orange.withValues(alpha: 0.1);
      case 'advisory':
      case 'yellow':
        return Colors.yellow.withValues(alpha: 0.1);
      default:
        return Colors.grey.withValues(alpha: 0.1);
    }
  }

  Color _getAlertBorderColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'red':
        return Colors.red.withValues(alpha: 0.3);
      case 'warning':
      case 'orange':
        return Colors.orange.withValues(alpha: 0.3);
      case 'advisory':
      case 'yellow':
        return Colors.yellow.withValues(alpha: 0.3);
      default:
        return Colors.grey.withValues(alpha: 0.3);
    }
  }

  Color _getAlertIconColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'red':
        return Colors.red;
      case 'warning':
      case 'orange':
        return Colors.orange;
      case 'advisory':
      case 'yellow':
        return Colors.amber.shade700;
      default:
        return Colors.grey;
    }
  }

  Color _getAlertTextColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'red':
        return Colors.red.shade800;
      case 'warning':
      case 'orange':
        return Colors.orange.shade800;
      case 'advisory':
      case 'yellow':
        return Colors.amber.shade800;
      default:
        return Colors.grey.shade800;
    }
  }
}
