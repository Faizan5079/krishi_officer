import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import '../../../core/app_export.dart';

class VoiceInputWidget extends StatefulWidget {
  final Function(String) onVoiceInput;
  final bool isListening;

  const VoiceInputWidget({
    Key? key,
    required this.onVoiceInput,
    this.isListening = false,
  }) : super(key: key);

  @override
  State<VoiceInputWidget> createState() => _VoiceInputWidgetState();
}

class _VoiceInputWidgetState extends State<VoiceInputWidget>
    with SingleTickerProviderStateMixin {

  final AudioRecorder _audioRecorder = AudioRecorder();
  final RecorderController _recorderController = RecorderController();

  bool _isRecording = false;
  bool _hasPermission = false;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeRecorder();

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _recorderController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _initializeRecorder() async {
    _hasPermission = await _requestMicrophonePermission();
    if (_hasPermission) {
      await _recorderController.checkPermission();
    }
  }

  Future<bool> _requestMicrophonePermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  // ============================================================
  // START RECORDING (STABLE + SAFE)
  // ============================================================

  Future<void> _startRecording() async {
    if (!_hasPermission) {
      _hasPermission = await _requestMicrophonePermission();
      if (!_hasPermission) return;
    }

    try {
      if (await _audioRecorder.hasPermission()) {
        final directory = await getTemporaryDirectory();
        final filePath = '${directory.path}/voice_input.m4a';

        //  Start real audio recorder first
        await _audioRecorder.start(
          const RecordConfig(
            encoder: AudioEncoder.aacLc,
            bitRate: 128000,
            sampleRate: 44100,
          ),
          path: filePath,
        );

        //  Then start waveform controller
        await _recorderController.record();

        setState(() {
          _isRecording = true;
        });

        _pulseController.repeat(reverse: true);
      }
    } catch (e) {
      debugPrint('Error starting recording: $e');
    }
  }

  // ============================================================
  // STOP RECORDING
  // ============================================================

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      await _recorderController.stop();

      _pulseController.stop();
      _pulseController.reset();

      setState(() {
        _isRecording = false;
      });

      if (path != null) {
        //  Controlled demo response (replace later with real STT)
        widget.onVoiceInput("Voice input received successfully.");
      }
    } catch (e) {
      debugPrint('Error stopping recording: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // ================= LISTENING UI =================
          if (_isRecording) ...[
            Container(
              height: 15.h,
              width: double.infinity,
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4.w),
                border: Border.all(
                  color: AppTheme.lightTheme.primaryColor.withOpacity(0.3),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    '🎙 Listening...',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      color: AppTheme.lightTheme.primaryColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Expanded(
                    child: AudioWaveforms(
                      enableGesture: false,
                      size: Size(double.infinity, 8.h),
                      recorderController: _recorderController,
                      waveStyle: WaveStyle(
                        waveColor: AppTheme.lightTheme.primaryColor,
                        extendWaveform: true,
                        showMiddleLine: false,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // ================= MIC BUTTON =================
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _isRecording ? _pulseAnimation.value : 1.0,
                    child: GestureDetector(
                      onTap:
                      _isRecording ? _stopRecording : _startRecording,
                      child: Container(
                        width: 16.w,
                        height: 16.w,
                        decoration: BoxDecoration(
                          color: _isRecording
                              ? AppTheme.lightTheme.colorScheme.error
                              : AppTheme.lightTheme.primaryColor,
                          borderRadius: BorderRadius.circular(8.w),
                          boxShadow: [
                            BoxShadow(
                              color: (_isRecording
                                  ? AppTheme.lightTheme.colorScheme.error
                                  : AppTheme.lightTheme.primaryColor)
                                  .withOpacity(0.3),
                              blurRadius: 8,
                              spreadRadius: _isRecording ? 4 : 0,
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
                  );
                },
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // ================= HELPER TEXT =================
          Text(
            _isRecording
                ? 'Tap to stop recording'
                : 'Tap to start voice input',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withOpacity(0.7),
              fontSize: 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}