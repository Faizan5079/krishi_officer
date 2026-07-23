import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RecentActivityWidget extends StatefulWidget {
  const RecentActivityWidget({Key? key}) : super(key: key);

  @override
  State<RecentActivityWidget> createState() => _RecentActivityWidgetState();
}

class _RecentActivityWidgetState extends State<RecentActivityWidget> {
  bool _isRefreshing = false;

  final List<Map<String, dynamic>> _activities = [
    {
      "type": "query",
      "title": "Bajra leaves turning pale",
      "description": "AI Assistant: Likely nitrogen deficiency. Apply 40kg urea per hectare.",
      "time": "2 hours ago",
      "icon": "chat",
      "color": Color(0xFF4CAF50),
    },
    {
      "type": "weather",
      "title": "Heat Wave Alert - Rajasthan",
      "description": "Temperature may reach 42°C in the next 48 hours.",
      "time": "4 hours ago",
      "icon": "warning",
      "color": Color(0xFFFF9800),
    },
    {
      "type": "community",
      "title": "Farmer from Jodhpur asked a question",
      "description": "Best irrigation method for cumin (Jeera) crop?",
      "time": "6 hours ago",
      "icon": "people",
      "color": Color(0xFF2196F3),
    },
    {
      "type": "market",
      "title": "Mustard (Sarson) price update",
      "description": "Today's price: ₹6,250/quintal (+₹120)",
      "time": "8 hours ago",
      "icon": "trending_up",
      "color": Color(0xFFE91E63),
    },
  ];

  Future<void> _refreshActivities() async {
    setState(() => _isRefreshing = true);

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));

    setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent Activities',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (_isRefreshing)
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppTheme.lightTheme.primaryColor,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 2.h),
          RefreshIndicator(
            onRefresh: _refreshActivities,
            color: AppTheme.lightTheme.primaryColor,
            child: ListView.separated(
              shrinkWrap: true,
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: _activities.length,
              separatorBuilder: (context, index) => SizedBox(height: 1.h),
              itemBuilder: (context, index) {
                final activity = _activities[index];
                return Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.lightTheme.dividerColor,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: (activity["color"] as Color).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: activity["icon"] as String,
                          color: activity["color"] as Color,
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${activity["title"]}',
                              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              '${activity["description"]}',
                              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              '${activity["time"]}',
                              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.5),
                                fontSize: 10.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
