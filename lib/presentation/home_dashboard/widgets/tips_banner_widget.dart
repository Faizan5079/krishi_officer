import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TipsBannerWidget extends StatefulWidget {
  const TipsBannerWidget({Key? key}) : super(key: key);

  @override
  State<TipsBannerWidget> createState() => _TipsBannerWidgetState();
}

class _TipsBannerWidgetState extends State<TipsBannerWidget> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _tips = [
    {
      "title": "Monsoon Farming",
      "description":
      "Provide necessary nutrients to rice during monsoon. Apply 45kg urea per hectare.",
      "icon": "water_drop",
      "color": Color(0xFF2196F3),
    },
    {
      "title": "Pest Control",
      "description":
      "Use bio-pesticides to prevent leaf pest attack. Neem oil is effective.",
      "icon": "bug_report",
      "color": Color(0xFF4CAF50),
    },
    {
      "title": "Harvest Time",
      "description":
      "Check color of grains to determine rice readiness. Harvest when 80% yellow.",
      "icon": "agriculture",
      "color": Color(0xFFFF9800),
    },
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(Duration(seconds: 5), () {
      if (mounted) {
        final nextIndex = (_currentIndex + 1) % _tips.length;
        _pageController.animateToPage(
          nextIndex,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        _startAutoScroll();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        itemCount: _tips.length,
        itemBuilder: (context, index) {
          final tip = _tips[index];
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 1.w),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  tip["color"] as Color,
                  (tip["color"] as Color).withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: (tip["color"] as Color).withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomIconWidget(
                    iconName: tip["icon"] as String,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${tip["title"]}',
                        style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        '${tip["description"]}',
                        style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
