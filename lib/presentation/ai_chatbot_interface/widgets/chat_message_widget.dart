import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../../core/app_export.dart';

class ChatMessageWidget extends StatelessWidget {
  final Map<String, dynamic> message;
  final VoidCallback? onPlayAudio;
  final VoidCallback? onSaveMessage;
  final VoidCallback? onShareMessage;
  final VoidCallback? onReportIssue;

  const ChatMessageWidget({
    Key? key,
    required this.message,
    this.onPlayAudio,
    this.onSaveMessage,
    this.onShareMessage,
    this.onReportIssue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ✅ SAFE NULL HANDLING
    final bool isUser = message['isUser'] ?? false;
    final String content = message['content'] ?? "";
    final DateTime timestamp = message['timestamp'] ?? DateTime.now();
    final bool hasAudio = message['hasAudio'] ?? false;
    final List<String> followUpQuestions =
        (message['followUpQuestions'] as List?)?.cast<String>() ?? [];

    return Container(
      margin: EdgeInsets.symmetric(vertical: 1.h, horizontal: 4.w),
      child: Column(
        crossAxisAlignment:
        isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.primaryColor,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  child: CustomIconWidget(
                    iconName: 'smart_toy',
                    color: Colors.white,
                    size: 4.w,
                  ),
                ),
                SizedBox(width: 2.w),
              ],
              Flexible(
                child: GestureDetector(
                  onLongPress:
                  !isUser ? () => _showMessageOptions(context) : null,
                  child: Container(
                    constraints: BoxConstraints(maxWidth: 75.w),
                    padding:
                    EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: isUser
                          ? AppTheme.lightTheme.primaryColor
                          : AppTheme.lightTheme.colorScheme.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(4.w),
                        topRight: Radius.circular(4.w),
                        bottomLeft:
                        isUser ? Radius.circular(4.w) : Radius.circular(1.w),
                        bottomRight:
                        isUser ? Radius.circular(1.w) : Radius.circular(4.w),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ///  MESSAGE TEXT
                        Text(
                          content,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: isUser
                                ? Colors.white
                                : AppTheme.lightTheme.colorScheme.onSurface,
                            fontSize: 13.sp,
                          ),
                        ),

                        /// AUDIO BUTTON
                        if (!isUser && hasAudio) ...[
                          SizedBox(height: 1.h),
                          GestureDetector(
                            onTap: onPlayAudio,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 3.w, vertical: 1.h),
                              decoration: BoxDecoration(
                                color: AppTheme.lightTheme.primaryColor
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(2.w),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CustomIconWidget(
                                    iconName: 'play_arrow',
                                    color: AppTheme.lightTheme.primaryColor,
                                    size: 4.w,
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    'Play Audio',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelMedium
                                        ?.copyWith(
                                      color: AppTheme.lightTheme.primaryColor,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              if (isUser) ...[
                SizedBox(width: 2.w),
                Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.secondary,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  child: CustomIconWidget(
                    iconName: 'person',
                    color: Colors.white,
                    size: 4.w,
                  ),
                ),
              ],
            ],
          ),

          SizedBox(height: 0.5.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: isUser ? 0 : 10.w),
            child: Text(
              _formatTimestamp(timestamp),
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withOpacity(0.6),
                fontSize: 10.sp,
              ),
            ),
          ),

          if (!isUser && followUpQuestions.isNotEmpty) ...[
            SizedBox(height: 1.h),
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Wrap(
                spacing: 2.w,
                runSpacing: 1.h,
                children: followUpQuestions
                    .map((question) => _buildFollowUpChip(question))
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFollowUpChip(String question) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(5.w),
        border: Border.all(
          color: AppTheme.lightTheme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        question,
        style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
          color: AppTheme.lightTheme.primaryColor,
          fontSize: 11.sp,
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }

  void _showMessageOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(5.w)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.bookmark),
              title: Text("Save Message"),
              onTap: () {
                Navigator.pop(context);
                onSaveMessage?.call();
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Text("Share"),
              onTap: () {
                Navigator.pop(context);
                onShareMessage?.call();
              },
            ),
            ListTile(
              leading: Icon(Icons.report),
              title: Text("Report Issue"),
              onTap: () {
                Navigator.pop(context);
                onReportIssue?.call();
              },
            ),
          ],
        ),
      ),
    );
  }
}