import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../core/app_export.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/quick_actions_grid_widget.dart';
import './widgets/recent_activity_widget.dart';
import './widgets/tips_banner_widget.dart';
import './widgets/voice_query_button_widget.dart';

// ====================== ADDED DASHBOARD IMPORTS ======================
// 🔥 These are newly created feature screens (DO NOT REMOVE)
//import '../weather_dashboard/weather_dashboard.dart';
//import '../community_dashboard/community_dashboard.dart';
//import '../profile_dashboard/profile_dashboard.dart';
// ====================================================================
import 'package:krishi_officer/presentation/weather_dashboard/weather_dashboard.dart';
import 'package:krishi_officer/presentation/community_dashboard/community_dashboard.dart';
import 'package:krishi_officer/presentation/profile_dashboard/profile_dashboard.dart';
//import '../market_dashboard/market_dashboard.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({Key? key}) : super(key: key);

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isOnline = true;

  String _farmerName = "Rajesh Kumar";
  String _weatherSummary = "25°C, Partly Cloudy, 60% Humidity";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _checkConnectivity();
    _listenToConnectivity();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _checkConnectivity() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    setState(() {
      _isOnline = connectivityResult != ConnectivityResult.none;
    });
  }

  void _listenToConnectivity() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      setState(() {
        _isOnline = result != ConnectivityResult.none;
      });
    });
  }

  void _handleQuickAction(String route) {
    Navigator.pushNamed(context, route);
  }

  void _handleVoiceQuery() {
    Navigator.pushNamed(context, '/ai-chatbot-interface');
  }

  void _showOfflineDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            CustomIconWidget(
              iconName: 'wifi_off',
              color: Colors.orange,
              size: 24,
            ),
            SizedBox(width: 2.w),
            Text('Offline Mode'),
          ],
        ),
        content: Text(
          'You are currently offline. Cached data is available. '
              'Sync will resume automatically when internet is restored.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [

            // ================= OFFLINE BANNER =================
            if (!_isOnline)
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 1.h),
                color: Colors.orange.withValues(alpha: 0.1),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomIconWidget(
                      iconName: 'wifi_off',
                      color: Colors.orange,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Offline mode - Showing cached data',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: Colors.orange.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    GestureDetector(
                      onTap: _showOfflineDialog,
                      child: CustomIconWidget(
                        iconName: 'info_outline',
                        color: Colors.orange,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),

            // ================= TAB BAR =================
            Container(
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Home', icon: Icon(Icons.home)),
                  Tab(text: 'Weather', icon: Icon(Icons.wb_cloudy)),
                  Tab(text: 'Market', icon: Icon(Icons.trending_up)),
                  Tab(text: 'Community', icon: Icon(Icons.people)),
                  Tab(text: 'Profile', icon: Icon(Icons.person)),
                ],
                labelColor: AppTheme.lightTheme.primaryColor,
                unselectedLabelColor: Colors.grey,
                indicatorSize: TabBarIndicatorSize.label,
              ),
            ),

            // ================= TAB VIEW =================
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [

                  // ================= HOME TAB =================
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        SizedBox(height: 2.h),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: GreetingHeaderWidget(
                            farmerName: _farmerName,
                            weatherSummary: _weatherSummary,
                          ),
                        ),

                        SizedBox(height: 3.h),

                        VoiceQueryButtonWidget(
                          onVoiceQuery: _handleVoiceQuery,
                        ),

                        SizedBox(height: 2.h),

                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 4.w),
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: _handleVoiceQuery,
                            icon: Icon(Icons.psychology, color: Colors.white),
                            label: Text(
                              'Ask AI Assistant',
                              style: AppTheme.lightTheme.textTheme.titleSmall
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                              AppTheme.lightTheme.primaryColor,
                              padding: EdgeInsets.symmetric(vertical: 2.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 3.h),

                        TipsBannerWidget(),

                        SizedBox(height: 3.h),

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Text(
                            'Key Services',
                            style: AppTheme.lightTheme.textTheme.titleMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        SizedBox(height: 2.h),

                        QuickActionsGridWidget(
                          onActionTap: _handleQuickAction,
                        ),

                        SizedBox(height: 3.h),

                        RecentActivityWidget(),

                        SizedBox(height: 3.h),
                      ],
                    ),
                  ),

                  // ================= REPLACED PLACEHOLDERS =================
                  // 🔥 These are now real demo dashboards

                  WeatherDashboard(),   // ADDED
                 // MarketDashboard(),    // ADDED
                  CommunityDashboard(), // ADDED
                  ProfileDashboard(),   // ADDED
                ],
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _handleVoiceQuery,
        backgroundColor: AppTheme.lightTheme.primaryColor,
        child: Icon(Icons.mic, size: 28),
      ),
    );
  }
}