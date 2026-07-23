import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../core/app_export.dart';

class SmartSuggestionsWidget extends StatelessWidget {
  final Function(String) onSuggestionTap;
  final Map<String, dynamic> farmerProfile;

  const SmartSuggestionsWidget({
    Key? key,
    required this.onSuggestionTap,
    required this.farmerProfile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final suggestions = _generateContextualSuggestions();

    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Personalized Header
          Text(
            'Smart Suggestions for ${farmerProfile['location'] ?? "Rajasthan"}',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
          SizedBox(height: 2.h),

          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: suggestions
                .map((suggestion) => _buildSuggestionChip(suggestion))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(Map<String, dynamic> suggestion) {
    final String query = suggestion['query'] ?? "";
    final String emoji = suggestion['emoji'] ?? "🌾";

    return GestureDetector(
      onTap: () => onSuggestionTap(query),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(5.w),
          border: Border.all(
            color: AppTheme.lightTheme.primaryColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              emoji,
              style: TextStyle(fontSize: 16.sp),
            ),
            SizedBox(width: 2.w),
            Flexible(
              child: Text(
                query,
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  color: AppTheme.lightTheme.primaryColor,
                  fontSize: 11.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _generateContextualSuggestions() {
    final currentMonth = DateTime.now().month;

    final cropType = farmerProfile['primaryCrop'] ?? 'Bajra';
    final location = farmerProfile['location'] ?? 'Jaipur , Rajasthan';

    List<Map<String, dynamic>> suggestions = [];

    /// Rajasthan Monsoon (July–September)
    if (currentMonth >= 7 && currentMonth <= 9) {
      suggestions.addAll([
        {
          'emoji': '🌧️',
          'query': 'How to protect $cropType during monsoon in Rajasthan?',
        },
        {
          'emoji': '🦠',
          'query': 'Common diseases in $cropType during rainy season?',
        },
      ]);
    }

    /// Winter (October–February)
    else if (currentMonth >= 10 || currentMonth <= 2) {
      suggestions.addAll([
        {
          'emoji': '🌾',
          'query': 'Best harvesting time for $cropType in Rajasthan?',
        },
        {
          'emoji': '💧',
          'query': 'Winter irrigation schedule for $cropType?',
        },
      ]);
    }

    /// Summer (March–June – Important in Rajasthan)
    else {
      suggestions.addAll([
        {
          'emoji': '☀️',
          'query': 'How to protect crops from extreme heat in Rajasthan?',
        },
        {
          'emoji': '💦',
          'query': 'Water-saving irrigation methods for desert farming?',
        },
      ]);
    }

    /// Rajasthan-Specific Additions
    suggestions.addAll([
      {
        'emoji': '💰',
        'query': 'Today’s mandi price of $cropType in $location?',
      },
      {
        'emoji': '🌿',
        'query': 'Organic $cropType farming methods in Rajasthan?',
      },
      {
        'emoji': '🚜',
        'query': 'Best equipment for $cropType farming?',
      },
      {
        'emoji': '🏛️',
        'query': 'Government schemes available for Rajasthan farmers?',
      },
      {
        'emoji': '🌤️',
        'query': 'Weather forecast for next 7 days in $location?',
      },
    ]);

    return suggestions.take(8).toList();
  }
}