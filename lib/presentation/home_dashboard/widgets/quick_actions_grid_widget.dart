import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class QuickActionsGridWidget extends StatelessWidget {
  final Function(String) onActionTap;

  const QuickActionsGridWidget({
    Key? key,
    required this.onActionTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> quickActions = [
      {
        "title": "Disease Detection",
        "subtitle": "Take a photo of the plant",
        "icon": "camera_alt",
        "color": Color(0xFF4CAF50),
        "route": "/disease-detection-camera",
      },
      {
        "title": "Fertilizer Planner",
        "subtitle": "Calculate fertilizer",
        "icon": "eco",
        "color": Color(0xFF2196F3),
        "route": "/fertilizer-planner",
      },
      {
        "title": "Crop Calendar",
        "subtitle": "Season guide",
        "icon": "calendar_today",
        "color": Color(0xFFFF9800),
        "route": "/crop-calendar",
      },
      {
        "title": "Government Schemes",
        "subtitle": "Subsidies & Schemes",
        "icon": "account_balance",
        "color": Color(0xFF9C27B0),
        "route": "/government-schemes-directory",
      },
      {
        "title": "Market Prices",
        "subtitle": "Today's rates",
        "icon": "trending_up",
        "color": Color(0xFFE91E63),
        "route": "/market-prices",
      },
      {
        "title": "Weather",
        "subtitle": "Rain & wind forecast",
        "icon": "wb_cloudy",
        "color": Color(0xFF00BCD4),
        "route": "/weather-alerts-dashboard",
      },
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 3.w,
          mainAxisSpacing: 2.h,
          childAspectRatio: 1.1,
        ),
        itemCount: quickActions.length,
        itemBuilder: (context, index) {
          final action = quickActions[index];
          return GestureDetector(
            onTap: () => onActionTap(action["route"] as String),
            onLongPress: () => _showActionPreview(context, action),
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.cardColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: (action["color"] as Color).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: CustomIconWidget(
                      iconName: action["icon"] as String,
                      color: action["color"] as Color,
                      size: 28,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Column(
                    children: [
                      Text(
                        '${action["title"]}',
                        style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        '${action["subtitle"]}',
                        style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showActionPreview(BuildContext context, Map<String, dynamic> action) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CustomIconWidget(
              iconName: action["icon"] as String,
              color: action["color"] as Color,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Text(
                '${action["title"]}',
                style: AppTheme.lightTheme.textTheme.titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: Text(
          '${action["subtitle"]}',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              onActionTap(action["route"] as String);
            },
            child: Text('Open'),
          ),
        ],
      ),
    );
  }
}
