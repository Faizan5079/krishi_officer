import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class VoiceQueryButtonWidget extends StatefulWidget {
  final VoidCallback? onVoiceQuery;

  const VoiceQueryButtonWidget({
    Key? key,
    this.onVoiceQuery,
  }) : super(key: key);

  @override
  State<VoiceQueryButtonWidget> createState() => _VoiceQueryButtonWidgetState();
}

class _VoiceQueryButtonWidgetState extends State<VoiceQueryButtonWidget>
    with TickerProviderStateMixin {
  bool _isRecording = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;
  final AudioRecorder _audioRecorder = AudioRecorder();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      await _stopRecording();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        await _audioRecorder.start(const RecordConfig(),
            path: 'voice_query.m4a');
        setState(() => _isRecording = true);
        _animationController.repeat();
        widget.onVoiceQuery?.call();
      } else {
        await Permission.microphone.request();
      }
    } catch (e) {
      // Handle error gracefully
      setState(() => _isRecording = false);
    }
  }

  Future<void> _stopRecording() async {
    try {
      await _audioRecorder.stop();
      setState(() => _isRecording = false);
      _animationController.stop();
      _animationController.reset();
    } catch (e) {
      // Handle error gracefully
      setState(() => _isRecording = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: _toggleRecording,
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Stack(
              alignment: Alignment.center,
              children: [
                // Pulse effect
                if (_isRecording)
                  Container(
                    width: 20.w * (1 + _pulseAnimation.value * 0.3),
                    height: 20.w * (1 + _pulseAnimation.value * 0.3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.lightTheme.primaryColor
                          .withValues(alpha: 0.3 * (1 - _pulseAnimation.value)),
                    ),
                  ),
                // Main button
                Transform.scale(
                  scale: _isRecording ? _scaleAnimation.value : 1.0,
                  child: Container(
                    width: 18.w,
                    height: 18.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: _isRecording
                            ? [Colors.red, Colors.red.shade700]
                            : [
                          AppTheme.lightTheme.primaryColor,
                          AppTheme.lightTheme.primaryColor
                              .withValues(alpha: 0.8),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (_isRecording
                              ? Colors.red
                              : AppTheme.lightTheme.primaryColor)
                              .withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CustomIconWidget(
                      iconName: _isRecording ? 'stop' : 'mic',
                      color: Colors.white,
                      size: 8.w,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
