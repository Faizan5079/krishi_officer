import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/application_status_widget.dart';
import './widgets/filter_chips_widget.dart';
import './widgets/scheme_card_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/success_stories_widget.dart';

class GovernmentSchemesDirectory extends StatefulWidget {
  const GovernmentSchemesDirectory({Key? key}) : super(key: key);

  @override
  State<GovernmentSchemesDirectory> createState() =>
      _GovernmentSchemesDirectoryState();
}

class _GovernmentSchemesDirectoryState extends State<GovernmentSchemesDirectory>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';
  List<String> _selectedFilters = [];
  bool _showFilters = false;

  // Mock data for government schemes
  final List<Map<String, dynamic>> _allSchemes = [
    {
      "id": 1,
      "name": "PM-KISAN Samman Nidhi",
      "description":
      "Direct income support to small and marginal farmers with landholding up to 2 hectares",
      "benefitAmount": "₹6,000 per year",
      "deadline": "31 Dec 2024",
      "daysLeft": 45,
      "isEligible": true,
      "category": "crop_support",
      "eligibilityCriteria": [
        "Small/marginal farmer",
        "Landholding ≤ 2 hectares",
        "Valid Aadhaar"
      ],
      "requiredDocuments": [
        "Aadhaar Card",
        "Land Records",
        "Bank Account Details"
      ],
      "applicationProcess": "Online through PM-KISAN portal or CSC centers",
      "approvalTimeline": "30-45 days",
    },
    {
      "id": 2,
      "name": "Pradhan Mantri Fasal Bima Yojana",
      "description":
      "Crop insurance scheme providing financial support to farmers in case of crop failure",
      "benefitAmount": "Up to ₹2,00,000",
      "deadline": "15 Jan 2025",
      "daysLeft": 67,
      "isEligible": true,
      "category": "insurance",
      "eligibilityCriteria": [
        "All farmers",
        "Crop cultivation proof",
        "Premium payment"
      ],
      "requiredDocuments": [
        "Aadhaar Card",
        "Land Records",
        "Sowing Certificate",
        "Bank Details"
      ],
      "applicationProcess": "Through banks, CSCs, or insurance companies",
      "approvalTimeline": "15-20 days",
    },
    {
      "id": 3,
      "name": "Kisan Credit Card Scheme",
      "description":
      "Credit facility for farmers to meet their agricultural and allied activities requirements",
      "benefitAmount": "Up to ₹3,00,000",
      "deadline": "Ongoing",
      "daysLeft": 365,
      "isEligible": false,
      "category": "loan",
      "eligibilityCriteria": [
        "Landowner farmers",
        "Tenant farmers",
        "Sharecroppers",
        "SHG members"
      ],
      "requiredDocuments": [
        "Identity Proof",
        "Address Proof",
        "Land Documents",
        "Income Proof"
      ],
      "applicationProcess": "Visit nearest bank branch with required documents",
      "approvalTimeline": "7-15 days",
    },
    {
      "id": 4,
      "name": "Sub-Mission on Agricultural Mechanization",
      "description":
      "Financial assistance for purchase of agricultural machinery and equipment",
      "benefitAmount": "40-50% subsidy",
      "deadline": "28 Feb 2025",
      "daysLeft": 111,
      "isEligible": true,
      "category": "equipment",
      "eligibilityCriteria": [
        "All categories of farmers",
        "Custom Hiring Centers",
        "FPOs"
      ],
      "requiredDocuments": [
        "Aadhaar Card",
        "Land Records",
        "Bank Account",
        "Quotation"
      ],
      "applicationProcess": "Online through DBT Agriculture portal",
      "approvalTimeline": "21-30 days",
    },
    {
      "id": 5,
      "name": "National Mission for Sustainable Agriculture",
      "description":
      "Promoting sustainable agriculture practices and climate resilient farming",
      "benefitAmount": "₹15,000-50,000",
      "deadline": "20 Mar 2025",
      "daysLeft": 131,
      "isEligible": true,
      "category": "training",
      "eligibilityCriteria": [
        "Progressive farmers",
        "Women farmers",
        "Young farmers"
      ],
      "requiredDocuments": [
        "Aadhaar Card",
        "Land Records",
        "Training Certificate"
      ],
      "applicationProcess": "Through State Agriculture Departments",
      "approvalTimeline": "45-60 days",
    },
    {
      "id": 6,
      "name": "Rashtriya Krishi Vikas Yojana",
      "description":
      "Comprehensive scheme for holistic development of agriculture and allied sectors",
      "benefitAmount": "₹25,000-1,00,000",
      "deadline": "05 Jan 2025",
      "daysLeft": 5,
      "isEligible": false,
      "category": "high_benefit",
      "eligibilityCriteria": [
        "Farmer Producer Organizations",
        "Cooperatives",
        "Private Companies"
      ],
      "requiredDocuments": [
        "Registration Certificate",
        "Project Proposal",
        "Financial Records"
      ],
      "applicationProcess": "Through State Implementing Agencies",
      "approvalTimeline": "60-90 days",
    },
  ];

  // Mock data for user applications
  final List<Map<String, dynamic>> _userApplications = [
    {
      "id": 1,
      "schemeName": "PM-KISAN Samman Nidhi",
      "applicationId": "PMK2024001234",
      "status": "approved",
      "submittedDate": "15 Nov 2024",
      "nextAction": "Amount credited to account",
      "benefitAmount": "₹2,000",
    },
    {
      "id": 2,
      "schemeName": "Pradhan Mantri Fasal Bima Yojana",
      "applicationId": "PMFBY2024005678",
      "status": "under_review",
      "submittedDate": "28 Nov 2024",
      "nextAction": "Document verification pending",
      "benefitAmount": "₹50,000",
    },
    {
      "id": 3,
      "schemeName": "Sub-Mission on Agricultural Mechanization",
      "applicationId": "SMAM2024009876",
      "status": "pending",
      "submittedDate": "02 Dec 2024",
      "nextAction": "Awaiting approval",
      "benefitAmount": "₹75,000",
    },
  ];

  // Mock data for success stories
  final List<Map<String, dynamic>> _successStories = [
    {
      "id": 1,
      "farmerName": "Rajesh Kumar",
      "location": "Rajasthan",
      "schemeName": "PM-KISAN",
      "benefit": "₹6,000 annually",
      "impact": "Improved seed quality and increased crop yield by 25%",
      "imageUrl":
      "https://images.pexels.com/photos/2252584/pexels-photo-2252584.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": 2,
      "farmerName": "Priya Nair",
      "location": "Rajasthan",
      "schemeName": "Fasal Bima Yojana",
      "benefit": "₹1,20,000 claim",
      "impact": "Recovered from crop loss due to unexpected rainfall",
      "imageUrl":
      "https://images.pexels.com/photos/1595104/pexels-photo-1595104.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": 3,
      "farmerName": "Suresh Patel",
      "location": "Gujarat",
      "schemeName": "Agricultural Mechanization",
      "benefit": "₹80,000 subsidy",
      "impact": "Purchased tractor, reduced labor costs by 40%",
      "imageUrl":
      "https://images.pexels.com/photos/1595108/pexels-photo-1595108.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
  ];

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

  List<Map<String, dynamic>> get _filteredSchemes {
    List<Map<String, dynamic>> filtered = _allSchemes;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((scheme) {
        final name = (scheme['name'] ?? '').toLowerCase();
        final description = (scheme['description'] ?? '').toLowerCase();
        final query = _searchQuery.toLowerCase();
        return name.contains(query) || description.contains(query);
      }).toList();
    }

    // Apply category filters
    if (_selectedFilters.isNotEmpty) {
      filtered = filtered.where((scheme) {
        if (_selectedFilters.contains('eligible') &&
            !(scheme['isEligible'] ?? false)) {
          return false;
        }
        if (_selectedFilters.contains('urgent') &&
            (scheme['daysLeft'] ?? 0) > 30) {
          return false;
        }
        if (_selectedFilters.contains('high_benefit')) {
          final benefit = scheme['benefitAmount'] ?? '';
          if (!benefit.contains('50,000') &&
              !benefit.contains('1,00,000') &&
              !benefit.contains('2,00,000')) {
            return false;
          }
        }

        final schemeCategory = scheme['category'] ?? '';
        final categoryFilters = _selectedFilters
            .where((filter) => [
          'crop_support',
          'equipment',
          'insurance',
          'loan',
          'training'
        ].contains(filter))
            .toList();

        if (categoryFilters.isNotEmpty &&
            !categoryFilters.contains(schemeCategory)) {
          return false;
        }

        return true;
      }).toList();
    }

    return filtered;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _onFilterToggle(String filter) {
    setState(() {
      if (_selectedFilters.contains(filter)) {
        _selectedFilters.remove(filter);
      } else {
        _selectedFilters.add(filter);
      }
    });
  }

  void _onClearAllFilters() {
    setState(() {
      _selectedFilters.clear();
    });
  }

  void _onSchemeCardTap(Map<String, dynamic> scheme) {
    _showSchemeDetails(scheme);
  }

  void _onSaveScheme(Map<String, dynamic> scheme) {
    Fluttertoast.showToast(
      msg: "Scheme saved to your favorites",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onShareScheme(Map<String, dynamic> scheme) {
    Fluttertoast.showToast(
      msg: "Scheme details shared successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onSetReminder(Map<String, dynamic> scheme) {
    Fluttertoast.showToast(
      msg: "Reminder set for application deadline",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onApplicationTap(Map<String, dynamic> application) {
    _showApplicationDetails(application);
  }

  void _onStoryTap(Map<String, dynamic> story) {
    _showSuccessStoryDetails(story);
  }

  void _showSchemeDetails(Map<String, dynamic> scheme) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSchemeDetailsSheet(scheme),
    );
  }

  void _showApplicationDetails(Map<String, dynamic> application) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildApplicationDetailsSheet(application),
    );
  }

  void _showSuccessStoryDetails(Map<String, dynamic> story) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSuccessStorySheet(story),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Government Schemes',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Fluttertoast.showToast(
                msg: "Connecting to agricultural officer...",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
              );
            },
            icon: CustomIconWidget(
              iconName: 'support_agent',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 24,
            ),
          ),
          SizedBox(width: 2.w),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All Schemes'),
            Tab(text: 'My Applications'),
            Tab(text: 'Success Stories'),
          ],
        ),
      ),
      body: Column(
        children: [
          SearchBarWidget(
            searchQuery: _searchQuery,
            onSearchChanged: _onSearchChanged,
            onFilterTap: () => setState(() => _showFilters = !_showFilters),
            hasActiveFilters: _selectedFilters.isNotEmpty,
          ),
          if (_showFilters)
            FilterChipsWidget(
              selectedFilters: _selectedFilters,
              onFilterToggle: _onFilterToggle,
              onClearAll: _onClearAllFilters,
            ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSchemesTab(),
                _buildApplicationsTab(),
                _buildSuccessStoriesTab(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Fluttertoast.showToast(
            msg: "Opening eligibility checker...",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
          );
        },
        icon: CustomIconWidget(
          iconName: 'fact_check',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 20,
        ),
        label: Text(
          'Check Eligibility',
          style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      ),
    );
  }

  Widget _buildSchemesTab() {
    final filteredSchemes = _filteredSchemes;

    if (filteredSchemes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.3),
              size: 64,
            ),
            SizedBox(height: 2.h),
            Text(
              'No schemes found',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.7),
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Try adjusting your search or filters',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.only(bottom: 10.h),
      itemCount: filteredSchemes.length,
      itemBuilder: (context, index) {
        final scheme = filteredSchemes[index];
        return SchemeCardWidget(
          scheme: scheme,
          onTap: () => _onSchemeCardTap(scheme),
          onSave: () => _onSaveScheme(scheme),
          onShare: () => _onShareScheme(scheme),
          onReminder: () => _onSetReminder(scheme),
        );
      },
    );
  }

  Widget _buildApplicationsTab() {
    return SingleChildScrollView(
      child: ApplicationStatusWidget(
        applications: _userApplications,
        onApplicationTap: _onApplicationTap,
      ),
    );
  }

  Widget _buildSuccessStoriesTab() {
    return SingleChildScrollView(
      child: SuccessStoriesWidget(
        stories: _successStories,
        onStoryTap: _onStoryTap,
      ),
    );
  }

  Widget _buildSchemeDetailsSheet(Map<String, dynamic> scheme) {
    return Container(
      height: 85.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 1.h),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme['name'] ?? '',
                    style:
                    AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    scheme['description'] ?? '',
                    style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurface
                          .withValues(alpha: 0.8),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  _buildDetailSection(
                      'Benefit Amount', scheme['benefitAmount'] ?? ''),
                  _buildDetailSection(
                      'Application Deadline', scheme['deadline'] ?? ''),
                  _buildDetailSection(
                      'Approval Timeline', scheme['approvalTimeline'] ?? ''),
                  _buildListSection(
                      'Eligibility Criteria',
                      (scheme['eligibilityCriteria'] as List?)
                          ?.cast<String>() ??
                          []),
                  _buildListSection(
                      'Required Documents',
                      (scheme['requiredDocuments'] as List?)?.cast<String>() ??
                          []),
                  _buildDetailSection('Application Process',
                      scheme['applicationProcess'] ?? ''),
                  SizedBox(height: 4.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Fluttertoast.showToast(
                          msg: "Redirecting to application portal...",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );
                      },
                      child: Text('Apply Now'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApplicationDetailsSheet(Map<String, dynamic> application) {
    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 1.h),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Application Details',
                    style:
                    AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  _buildDetailSection(
                      'Scheme Name', application['schemeName'] ?? ''),
                  _buildDetailSection(
                      'Application ID', application['applicationId'] ?? ''),
                  _buildDetailSection('Status', application['status'] ?? ''),
                  _buildDetailSection(
                      'Submitted Date', application['submittedDate'] ?? ''),
                  _buildDetailSection(
                      'Expected Benefit', application['benefitAmount'] ?? ''),
                  _buildDetailSection(
                      'Next Action', application['nextAction'] ?? ''),
                  SizedBox(height: 3.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Fluttertoast.showToast(
                          msg: "Application status updated",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );
                      },
                      child: Text('Track Application'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessStorySheet(Map<String, dynamic> story) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 1.h),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CustomImageWidget(
                      imageUrl: story['imageUrl'] ?? '',
                      width: double.infinity,
                      height: 25.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    'Success Story',
                    style:
                    AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  _buildDetailSection('Farmer Name', story['farmerName'] ?? ''),
                  _buildDetailSection('Location', story['location'] ?? ''),
                  _buildDetailSection('Scheme Used', story['schemeName'] ?? ''),
                  _buildDetailSection(
                      'Benefit Received', story['benefit'] ?? ''),
                  _buildDetailSection('Impact', story['impact'] ?? ''),
                  SizedBox(height: 3.h),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Fluttertoast.showToast(
                          msg: "Story shared successfully",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );
                      },
                      child: Text('Share Story'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailSection(String title, String content) {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            content,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListSection(String title, List<String> items) {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          SizedBox(height: 1.h),
          ...items
              .map((item) => Padding(
            padding: EdgeInsets.only(bottom: 0.5.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '• ',
                  style: AppTheme.lightTheme.textTheme.bodyMedium
                      ?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Expanded(
                  child: Text(
                    item,
                    style: AppTheme.lightTheme.textTheme.bodyMedium
                        ?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ))
              .toList(),
        ],
      ),
    );
  }
}
