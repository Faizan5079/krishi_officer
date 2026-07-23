
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/analysis_results_widget.dart';
import './widgets/camera_overlay_widget.dart';
import './widgets/capture_button_widget.dart';
import './widgets/image_preview_widget.dart';

class DiseaseDetectionCamera extends StatefulWidget {
  const DiseaseDetectionCamera({Key? key}) : super(key: key);

  @override
  State<DiseaseDetectionCamera> createState() => _DiseaseDetectionCameraState();
}

class _DiseaseDetectionCameraState extends State<DiseaseDetectionCamera>
    with WidgetsBindingObserver {
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];
  bool _isCameraInitialized = false;
  bool _isFlashOn = false;
  bool _isFrontCamera = false;
  bool _isCapturing = false;
  bool _isAnalyzing = false;
  String? _capturedImagePath;
  Map<String, dynamic>? _analysisResults;
  String _currentView = 'camera'; // camera, preview, results

  final ImagePicker _imagePicker = ImagePicker();

  // Mock analysis data for demonstration
  final Map<String, dynamic> _mockAnalysisData = {
    "disease": {
      "name": "Leaf Blight Disease",
      "scientificName": "Alternaria alternata",
      "confidence": 92,
      "severity": "Moderate",
      "description":
      "Leaf blight is a common fungal disease that affects various crops, causing brown spots and yellowing of leaves. It typically occurs in humid conditions and can spread rapidly if not treated promptly.",
      "symptoms": [
        "Brown spots on leaves",
        "Yellowing around spots",
        "Leaf curling",
        "Premature leaf drop"
      ]
    },
    "treatments": [
      {
        "type": "Organic",
        "name": "Neem Oil Spray",
        "description":
        "Mix 2ml neem oil per liter of water. Spray in evening hours.",
        "cost": "₹50-80",
        "effectiveness": "75%",
        "application": "Spray every 7 days for 3 weeks"
      },
      {
        "type": "Chemical",
        "name": "Copper Fungicide",
        "description":
        "Use copper-based fungicide as per manufacturer instructions.",
        "cost": "₹120-150",
        "effectiveness": "90%",
        "application": "Spray every 10 days for 2 applications"
      }
    ],
    "prevention": [
      "Ensure proper air circulation between plants",
      "Avoid overhead watering during humid conditions",
      "Remove infected plant debris regularly",
      "Apply preventive fungicide during monsoon season",
      "Maintain optimal plant spacing",
      "Use disease-resistant varieties when available"
    ]
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      _cameraController?.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCamera();
    }
  }

  Future<bool> _requestCameraPermission() async {
    if (kIsWeb) return true;

    final status = await Permission.camera.request();
    return status.isGranted;
  }

  Future<void> _initializeCamera() async {
    try {
      if (!await _requestCameraPermission()) {
        _showPermissionDeniedDialog();
        return;
      }

      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        _showNoCameraDialog();
        return;
      }

      final camera = kIsWeb
          ? _cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => _cameras.first,
      )
          : _cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      );

      _cameraController = CameraController(
        camera,
        kIsWeb ? ResolutionPreset.medium : ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      await _applySettings();

      if (mounted) {
        setState(() {
          _isCameraInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Camera initialization error: $e');
      if (mounted) {
        _showCameraErrorDialog();
      }
    }
  }

  Future<void> _applySettings() async {
    if (_cameraController == null) return;

    try {
      await _cameraController!.setFocusMode(FocusMode.auto);
      if (!kIsWeb) {
        await _cameraController!.setFlashMode(FlashMode.auto);
      }
    } catch (e) {
      debugPrint('Settings error: $e');
    }
  }

  Future<void> _capturePhoto() async {
    if (_cameraController == null ||
        !_cameraController!.value.isInitialized ||
        _isCapturing) {
      return;
    }

    try {
      setState(() => _isCapturing = true);

      final XFile photo = await _cameraController!.takePicture();

      setState(() {
        _capturedImagePath = photo.path;
        _currentView = 'preview';
        _isCapturing = false;
      });
    } catch (e) {
      debugPrint('Capture error: $e');
      setState(() => _isCapturing = false);
      _showErrorSnackBar('Failed to capture photo. Please try again.');
    }
  }

  Future<void> _selectFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _capturedImagePath = image.path;
          _currentView = 'preview';
        });
      }
    } catch (e) {
      debugPrint('Gallery selection error: $e');
      _showErrorSnackBar('Failed to select image from gallery.');
    }
  }

  Future<void> _toggleFlash() async {
    if (_cameraController == null || kIsWeb) return;

    try {
      final newFlashMode = _isFlashOn ? FlashMode.off : FlashMode.torch;
      await _cameraController!.setFlashMode(newFlashMode);
      setState(() => _isFlashOn = !_isFlashOn);
    } catch (e) {
      debugPrint('Flash toggle error: $e');
    }
  }

  Future<void> _flipCamera() async {
    if (_cameras.length < 2) return;

    try {
      setState(() => _isCameraInitialized = false);
      await _cameraController?.dispose();

      final newCamera = _isFrontCamera
          ? _cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => _cameras.first,
      )
          : _cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => _cameras.first,
      );

      _cameraController = CameraController(
        newCamera,
        kIsWeb ? ResolutionPreset.medium : ResolutionPreset.high,
        enableAudio: false,
      );

      await _cameraController!.initialize();
      await _applySettings();

      setState(() {
        _isFrontCamera = !_isFrontCamera;
        _isCameraInitialized = true;
        _isFlashOn = false; // Reset flash when switching cameras
      });
    } catch (e) {
      debugPrint('Camera flip error: $e');
      _showErrorSnackBar('Failed to switch camera.');
    }
  }

  Future<void> _analyzeImage() async {
    if (_capturedImagePath == null) return;

    setState(() => _isAnalyzing = true);

    try {
      // Simulate AI analysis with realistic delay
      await Future.delayed(Duration(seconds: 3));

      setState(() {
        _analysisResults = _mockAnalysisData;
        _currentView = 'results';
        _isAnalyzing = false;
      });
    } catch (e) {
      debugPrint('Analysis error: $e');
      setState(() => _isAnalyzing = false);
      _showErrorSnackBar('Analysis failed. Please try again.');
    }
  }

  void _retakePhoto() {
    setState(() {
      _capturedImagePath = null;
      _currentView = 'camera';
      _analysisResults = null;
    });
  }

  void _startNewScan() {
    setState(() {
      _capturedImagePath = null;
      _analysisResults = null;
      _currentView = 'camera';
    });
  }

  void _saveResults() {
    // Implement save functionality
    _showSuccessSnackBar('Results saved successfully!');
  }

  void _shareResults() {
    // Implement share functionality
    _showSuccessSnackBar('Results shared successfully!');
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Camera Permission Required'),
        content: Text(
            'Please grant camera permission to use disease detection feature.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Settings'),
          ),
        ],
      ),
    );
  }

  void _showNoCameraDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('No Camera Available'),
        content: Text('No camera found on this device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showCameraErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Camera Error'),
        content: Text('Failed to initialize camera. Please try again.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeCamera();
            },
            child: Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.lightTheme.colorScheme.error,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.lightTheme.primaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentView) {
      case 'preview':
        return _capturedImagePath != null
            ? ImagePreviewWidget(
          imagePath: _capturedImagePath!,
          onRetake: _retakePhoto,
          onAnalyze: _analyzeImage,
          isAnalyzing: _isAnalyzing,
        )
            : _buildCameraView();
      case 'results':
        return _analysisResults != null
            ? AnalysisResultsWidget(
          analysisData: _analysisResults!,
          onNewScan: _startNewScan,
          onSaveResults: _saveResults,
          onShareResults: _shareResults,
        )
            : _buildCameraView();
      default:
        return _buildCameraView();
    }
  }

  Widget _buildCameraView() {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: Colors.white,
            size: 24,
          ),
        ),
        title: Text(
          'Disease Detection',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.pushNamed(context, '/ai-chatbot-interface'),
            icon: CustomIconWidget(
              iconName: 'chat',
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Camera preview
          if (_isCameraInitialized && _cameraController != null)
            Positioned.fill(
              child: CameraPreview(_cameraController!),
            )
          else
            Positioned.fill(
              child: Container(
                color: Colors.black,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.lightTheme.primaryColor,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Initializing Camera...',
                        style:
                        AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Camera overlay with controls
          if (_isCameraInitialized)
            CameraOverlayWidget(
              isFlashOn: _isFlashOn,
              isFrontCamera: _isFrontCamera,
              onFlashToggle: _toggleFlash,
              onCameraFlip: _flipCamera,
              onGalleryTap: _selectFromGallery,
            ),

          // Capture button
          if (_isCameraInitialized)
            Positioned(
              bottom: 8.h,
              left: 0,
              right: 0,
              child: Center(
                child: CaptureButtonWidget(
                  onCapture: _capturePhoto,
                  isProcessing: _isCapturing,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
