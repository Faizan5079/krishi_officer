import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AnalysisResultsWidget extends StatefulWidget {
  final Map<String, dynamic> analysisData;
  final VoidCallback onNewScan;
  final VoidCallback onSaveResults;
  final VoidCallback onShareResults;

  const AnalysisResultsWidget({
    Key? key,
    required this.analysisData,
    required this.onNewScan,
    required this.onSaveResults,
    required this.onShareResults,
  }) : super(key: key);

  @override
  State<AnalysisResultsWidget> createState() => _AnalysisResultsWidgetState();
}

class _AnalysisResultsWidgetState extends State<AnalysisResultsWidget>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _isVoiceEnabled = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Disease Analysis Results'),
        actions: [
          IconButton(
            onPressed: () => setState(() => _isVoiceEnabled = !_isVoiceEnabled),
            icon: CustomIconWidget(
              iconName: _isVoiceEnabled ? 'volume_up' : 'volume_off',
              color: _isVoiceEnabled
                  ? AppTheme.lightTheme.primaryColor
                  : AppTheme.lightTheme.colorScheme.onSurface,
              size: 24,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'save':
                  widget.onSaveResults();
                  break;
                case 'share':
                  widget.onShareResults();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [
                    CustomIconWidget(
                        iconName: 'save',
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        size: 20),
                    SizedBox(width: 2.w),
                    Text('Save Results'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [
                    CustomIconWidget(
                        iconName: 'share',
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        size: 20),
                    SizedBox(width: 2.w),
                    Text('Share Results'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Diagnosis'),
            Tab(text: 'Treatment'),
            Tab(text: 'Prevention'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDiagnosisTab(),
          _buildTreatmentTab(),
          _buildPreventionTab(),
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: widget.onNewScan,
                icon: CustomIconWidget(
                  iconName: 'camera_alt',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 20,
                ),
                label: Text('New Scan'),
              ),
            ),
            SizedBox(width: 4.w),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, '/ai-chatbot-interface'),
                icon: CustomIconWidget(
                  iconName: 'chat',
                  color: Colors.white,
                  size: 20,
                ),
                label: Text('Ask Expert'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosisTab() {
    final disease =
        widget.analysisData['disease'] as Map<String, dynamic>? ?? {};

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Disease identification card
          Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.primaryColor
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: 'biotech',
                          color: AppTheme.lightTheme.primaryColor,
                          size: 24,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              disease['name'] ?? 'Leaf Blight Disease',
                              style: AppTheme.lightTheme.textTheme.titleLarge
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              'Scientific Name: ${disease['scientificName'] ?? 'Alternaria alternata'}',
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.lightTheme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  // Confidence and severity
                  Row(
                    children: [
                      Expanded(
                        child: _buildMetricCard(
                          'Confidence',
                          '${disease['confidence'] ?? 92}%',
                          CustomIconWidget(
                            iconName: 'verified',
                            color: AppTheme.lightTheme.primaryColor,
                            size: 20,
                          ),
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: _buildMetricCard(
                          'Severity',
                          disease['severity'] ?? 'Moderate',
                          CustomIconWidget(
                            iconName: 'warning',
                            color: AppTheme.lightTheme.colorScheme.tertiary,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 3.h),

                  // Description
                  Text(
                    'Description',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    disease['description'] ??
                        'Leaf blight is a common fungal disease that affects various crops, causing brown spots and yellowing of leaves. It typically occurs in humid conditions and can spread rapidly if not treated promptly.',
                    style: AppTheme.lightTheme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 2.h),

          // Symptoms card
          Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'visibility',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Identified Symptoms',
                        style:
                        AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  ..._buildSymptomsList(disease['symptoms'] as List<String>? ??
                      [
                        'Brown spots on leaves',
                        'Yellowing around spots',
                        'Leaf curling',
                        'Premature leaf drop',
                      ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTreatmentTab() {
    final treatments =
        widget.analysisData['treatments'] as List<Map<String, dynamic>>? ??
            [
              {
                'type': 'Organic',
                'name': 'Neem Oil Spray',
                'description':
                'Mix 2ml neem oil per liter of water. Spray in evening hours.',
                'cost': '₹50-80',
                'effectiveness': '75%',
                'application': 'Spray every 7 days for 3 weeks',
              },
              {
                'type': 'Chemical',
                'name': 'Copper Fungicide',
                'description':
                'Use copper-based fungicide as per manufacturer instructions.',
                'cost': '₹120-150',
                'effectiveness': '90%',
                'application': 'Spray every 10 days for 2 applications',
              },
            ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recommended Treatments',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),

          ...treatments
              .map((treatment) => _buildTreatmentCard(treatment))
              .toList(),

          SizedBox(height: 2.h),

          // Application schedule
          Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'schedule',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Application Schedule',
                        style:
                        AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  _buildScheduleItem(
                      'Day 1', 'First application - Morning spray'),
                  _buildScheduleItem(
                      'Day 7', 'Second application - Evening spray'),
                  _buildScheduleItem(
                      'Day 14', 'Third application - Monitor progress'),
                  _buildScheduleItem(
                      'Day 21', 'Final assessment and follow-up'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreventionTab() {
    final preventionTips = widget.analysisData['prevention'] as List<String>? ??
        [
          'Ensure proper air circulation between plants',
          'Avoid overhead watering during humid conditions',
          'Remove infected plant debris regularly',
          'Apply preventive fungicide during monsoon season',
          'Maintain optimal plant spacing',
          'Use disease-resistant varieties when available',
        ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'shield',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Prevention Tips',
                        style:
                        AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  ...preventionTips
                      .map((tip) => _buildPreventionTip(tip))
                      .toList(),
                ],
              ),
            ),
          ),

          SizedBox(height: 2.h),

          // Follow-up monitoring
          Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'timeline',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 24,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Follow-up Monitoring',
                        style:
                        AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Monitor your crops regularly and take new photos if symptoms persist or worsen. Early detection and treatment are key to preventing disease spread.',
                    style: AppTheme.lightTheme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 2.h),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Set reminder for follow-up
                    },
                    icon: CustomIconWidget(
                      iconName: 'alarm',
                      color: Colors.white,
                      size: 20,
                    ),
                    label: Text('Set Monitoring Reminder'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, Widget icon) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          icon,
          SizedBox(height: 1.h),
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSymptomsList(List<String> symptoms) {
    return symptoms
        .map((symptom) => Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: 'fiber_manual_record',
            color: AppTheme.lightTheme.primaryColor,
            size: 8,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              symptom,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    ))
        .toList();
  }

  Widget _buildTreatmentCard(Map<String, dynamic> treatment) {
    return Card(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                  decoration: BoxDecoration(
                    color: treatment['type'] == 'Organic'
                        ? AppTheme.lightTheme.primaryColor
                        .withValues(alpha: 0.1)
                        : AppTheme.lightTheme.colorScheme.tertiary
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    treatment['type'] ?? '',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: treatment['type'] == 'Organic'
                          ? AppTheme.lightTheme.primaryColor
                          : AppTheme.lightTheme.colorScheme.tertiary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  'Effectiveness: ${treatment['effectiveness'] ?? ''}',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.h),
            Text(
              treatment['name'] ?? '',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              treatment['description'] ?? '',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            Row(
              children: [
                Expanded(
                  child: _buildInfoItem(
                      'Cost', treatment['cost'] ?? '', 'attach_money'),
                ),
                Expanded(
                  child: _buildInfoItem('Application',
                      treatment['application'] ?? '', 'schedule'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, String iconName) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: iconName,
          color:
          AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.6),
          size: 16,
        ),
        SizedBox(width: 1.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface
                      .withValues(alpha: 0.7),
                ),
              ),
              Text(
                value,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleItem(String day, String task) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 3.w),
          Text(
            day,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              task,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreventionTip(String tip) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconWidget(
            iconName: 'check_circle_outline',
            color: AppTheme.lightTheme.primaryColor,
            size: 16,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              tip,
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
