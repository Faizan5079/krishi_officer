
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ImagePreviewWidget extends StatefulWidget {
  final String imagePath;
  final VoidCallback onRetake;
  final VoidCallback onAnalyze;
  final bool isAnalyzing;

  const ImagePreviewWidget({
    Key? key,
    required this.imagePath,
    required this.onRetake,
    required this.onAnalyze,
    this.isAnalyzing = false,
  }) : super(key: key);

  @override
  State<ImagePreviewWidget> createState() => _ImagePreviewWidgetState();
}

class _ImagePreviewWidgetState extends State<ImagePreviewWidget> {
  Rect? _selectedArea;
  bool _showCropGuide = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: widget.onRetake,
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: Colors.white,
            size: 24,
          ),
        ),
        title: Text(
          'Preview & Analyze',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() => _showCropGuide = !_showCropGuide),
            icon: CustomIconWidget(
              iconName: _showCropGuide ? 'crop_free' : 'crop',
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Image preview with crop selection
          Expanded(
            child: Container(
              width: double.infinity,
              margin: EdgeInsets.all(4.w),
              child: Stack(
                children: [
                  // Main image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CustomImageWidget(
                      imageUrl: widget.imagePath,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // Crop guide overlay
                  if (_showCropGuide)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.lightTheme.primaryColor,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Container(
                            width: 60.w,
                            height: 30.h,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppTheme.lightTheme.colorScheme.tertiary,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomIconWidget(
                                    iconName: 'center_focus_strong',
                                    color: AppTheme
                                        .lightTheme.colorScheme.tertiary,
                                    size: 32,
                                  ),
                                  SizedBox(height: 1.h),
                                  Text(
                                    'Focus Area',
                                    style: AppTheme
                                        .lightTheme.textTheme.bodyMedium
                                        ?.copyWith(
                                      color: AppTheme
                                          .lightTheme.colorScheme.tertiary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Image quality indicators
          Container(
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface
                  .withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQualityIndicator('Lighting', true),
                _buildQualityIndicator('Focus', true),
                _buildQualityIndicator('Clarity', true),
              ],
            ),
          ),

          SizedBox(height: 2.h),

          // Action buttons
          Container(
            padding: EdgeInsets.all(4.w),
            child: Row(
              children: [
                // Retake button
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.isAnalyzing ? null : widget.onRetake,
                    icon: CustomIconWidget(
                      iconName: 'camera_alt',
                      color: widget.isAnalyzing
                          ? AppTheme.lightTheme.colorScheme.onSurface
                          .withValues(alpha: 0.5)
                          : AppTheme.lightTheme.primaryColor,
                      size: 20,
                    ),
                    label: Text('Retake'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 3.h),
                      side: BorderSide(
                        color: widget.isAnalyzing
                            ? AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.3)
                            : AppTheme.lightTheme.primaryColor,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 4.w),

                // Analyze button
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: widget.isAnalyzing ? null : widget.onAnalyze,
                    icon: widget.isAnalyzing
                        ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                        : CustomIconWidget(
                      iconName: 'biotech',
                      color: Colors.white,
                      size: 20,
                    ),
                    label: Text(widget.isAnalyzing
                        ? 'Analyzing...'
                        : 'Analyze Disease'),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 3.h),
                      backgroundColor: widget.isAnalyzing
                          ? AppTheme.lightTheme.colorScheme.onSurface
                          .withValues(alpha: 0.5)
                          : AppTheme.lightTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildQualityIndicator(String label, bool isGood) {
    return Column(
      children: [
        CustomIconWidget(
          iconName: isGood ? 'check_circle' : 'error',
          color: isGood
              ? AppTheme.lightTheme.colorScheme.primary
              : AppTheme.lightTheme.colorScheme.error,
          size: 24,
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: isGood
                ? AppTheme.lightTheme.colorScheme.primary
                : AppTheme.lightTheme.colorScheme.error,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
