import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CameraOverlayWidget extends StatelessWidget {
  final bool isFlashOn;
  final bool isFrontCamera;
  final VoidCallback onFlashToggle;
  final VoidCallback onCameraFlip;
  final VoidCallback onGalleryTap;

  const CameraOverlayWidget({
    Key? key,
    required this.isFlashOn,
    required this.isFrontCamera,
    required this.onFlashToggle,
    required this.onCameraFlip,
    required this.onGalleryTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Overlay guide for leaf positioning
        Center(
          child: Container(
            width: 70.w,
            height: 40.h,
            decoration: BoxDecoration(
              border: Border.all(
                color: AppTheme.lightTheme.primaryColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: 'eco',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 48,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Position leaf within frame',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    color: AppTheme.lightTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Ensure good lighting and focus',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),

        // Top controls
        Positioned(
          top: 8.h,
          left: 4.w,
          right: 4.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Flash toggle
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  onPressed: onFlashToggle,
                  icon: CustomIconWidget(
                    iconName: isFlashOn ? 'flash_on' : 'flash_off',
                    color: isFlashOn
                        ? AppTheme.lightTheme.colorScheme.tertiary
                        : Colors.white,
                    size: 24,
                  ),
                ),
              ),

              // Camera flip
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  onPressed: onCameraFlip,
                  icon: CustomIconWidget(
                    iconName: 'flip_camera_android',
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bottom controls
        Positioned(
          bottom: 8.h,
          left: 4.w,
          right: 4.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Gallery button
              Container(
                width: 15.w,
                height: 15.w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: onGalleryTap,
                  icon: CustomIconWidget(
                    iconName: 'photo_library',
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),

              // Capture button placeholder (handled in main screen)
              SizedBox(width: 20.w, height: 20.w),

              // Info button
              Container(
                width: 15.w,
                height: 15.w,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: () => _showCaptureGuide(context),
                  icon: CustomIconWidget(
                    iconName: 'info_outline',
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showCaptureGuide(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Capture Tips',
          style: AppTheme.lightTheme.textTheme.titleLarge,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTipItem('Hold phone steady'),
            _buildTipItem('Ensure good lighting'),
            _buildTipItem('Focus on affected areas'),
            _buildTipItem('Avoid shadows on leaf'),
            _buildTipItem('Fill frame with leaf'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Got it'),
          ),
        ],
      ),
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 0.5.h),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: 'check_circle',
            color: AppTheme.lightTheme.primaryColor,
            size: 16,
          ),
          SizedBox(width: 2.w),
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
