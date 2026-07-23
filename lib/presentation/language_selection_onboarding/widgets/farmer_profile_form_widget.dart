import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FarmerProfileFormWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onProfileComplete;
  final VoidCallback onSkip;

  const FarmerProfileFormWidget({
    Key? key,
    required this.onProfileComplete,
    required this.onSkip,
  }) : super(key: key);

  @override
  State<FarmerProfileFormWidget> createState() =>
      _FarmerProfileFormWidgetState();
}

class _FarmerProfileFormWidgetState extends State<FarmerProfileFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();

  String? _selectedFarmSize;
  String? _selectedIrrigationType;
  List<String> _selectedCrops = [];
  bool _isVoiceInputActive = false;

  final List<String> _farmSizes = [
    'Less than 1 acre',
    '1-2 acres',
    '2-5 acres',
    '5-10 acres',
    'More than 10 acres',
  ];

  final List<String> _irrigationTypes = [
    'Rain-fed',
    'Bore well',
    'Canal irrigation',
    'Drip irrigation',
    'Sprinkler system',
  ];

  final List<Map<String, dynamic>> _cropOptions = [
    {'name': 'Bajra', 'icon': 'grass', 'localName': 'बाजरा'},
    {'name': 'Wheat', 'icon': 'grain', 'localName': 'गेहूं'},
    {'name': 'Mustard', 'icon': 'local_florist', 'localName': 'सरसों'},
    {'name': 'Moong', 'icon': 'eco', 'localName': 'मूंग'},
    {'name': 'Guar', 'icon': 'spa', 'localName': 'ग्वार'},
    {'name': 'Cotton', 'icon': 'filter_vintage', 'localName': 'कपास'},
    {'name': 'Cumin (Jeera)', 'icon': 'scatter_plot', 'localName': 'जीरा'},
    {'name': 'Barley', 'icon': 'grass', 'localName': 'जौ'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _toggleCropSelection(String crop) {
    setState(() {
      if (_selectedCrops.contains(crop)) {
        _selectedCrops.remove(crop);
      } else {
        _selectedCrops.add(crop);
      }
    });
  }

  void _submitProfile() {
    if (_formKey.currentState?.validate() ?? false) {
      final profileData = {
        'name': _nameController.text.trim(),
        'location': _locationController.text.trim(),
        'farmSize': _selectedFarmSize,
        'irrigationType': _selectedIrrigationType,
        'crops': _selectedCrops,
        'completedAt': DateTime.now().toIso8601String(),
      };
      widget.onProfileComplete(profileData);
    }
  }

  Widget _buildVoiceInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.outline,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller,
                  validator: validator,
                  style: AppTheme.lightTheme.textTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: hint,
                    prefixIcon: Icon(
                      icon,
                      color: AppTheme.lightTheme.primaryColor,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 2.h,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isVoiceInputActive = !_isVoiceInputActive;
                  });
                  // Voice input functionality would be implemented here
                },
                child: Container(
                  margin: EdgeInsets.all(2.w),
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: _isVoiceInputActive
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.lightTheme.primaryColor
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomIconWidget(
                    iconName: 'mic',
                    color: _isVoiceInputActive
                        ? Colors.white
                        : AppTheme.lightTheme.primaryColor,
                    size: 6.w,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.outline,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Row(
                children: [
                  Icon(
                    icon,
                    color: AppTheme.lightTheme.primaryColor,
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Select $label',
                    style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurface
                          .withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              isExpanded: true,
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: AppTheme.lightTheme.textTheme.bodyLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: onChanged,
              icon: CustomIconWidget(
                iconName: 'keyboard_arrow_down',
                color: AppTheme.lightTheme.primaryColor,
                size: 6.w,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCropSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Primary Crops',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          'Select crops you grow (tap to select multiple)',
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface
                .withValues(alpha: 0.7),
          ),
        ),
        SizedBox(height: 2.h),
        Wrap(
          spacing: 2.w,
          runSpacing: 1.h,
          children: _cropOptions.map((crop) {
            final isSelected = _selectedCrops.contains(crop['name']);
            return GestureDetector(
              onTap: () => _toggleCropSelection(crop['name']),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.lightTheme.primaryColor
                      : AppTheme.lightTheme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.lightTheme.colorScheme.outline,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: crop['icon'],
                      color: isSelected
                          ? Colors.white
                          : AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          crop['name'],
                          style: AppTheme.lightTheme.textTheme.labelLarge
                              ?.copyWith(
                            color: isSelected
                                ? Colors.white
                                : AppTheme.lightTheme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          crop['localName'],
                          style: AppTheme.lightTheme.textTheme.labelSmall
                              ?.copyWith(
                            color: isSelected
                                ? Colors.white.withValues(alpha: 0.8)
                                : AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6.w),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Your Farmer Profile',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                color: AppTheme.lightTheme.primaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Help us provide personalized farming guidance',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.7),
              ),
            ),
            SizedBox(height: 4.h),
            _buildVoiceInputField(
              controller: _nameController,
              label: 'Your Name',
              hint: 'Enter your full name',
              icon: Icons.person,
              validator: (value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            SizedBox(height: 3.h),
            _buildVoiceInputField(
              controller: _locationController,
              label: 'Farm Location',
              hint: 'Village, District',
              icon: Icons.location_on,
              validator: (value) {
                if (value?.trim().isEmpty ?? true) {
                  return 'Please enter your location';
                }
                return null;
              },
            ),
            SizedBox(height: 3.h),
            _buildDropdownField(
              label: 'Farm Size',
              value: _selectedFarmSize,
              items: _farmSizes,
              icon: Icons.landscape,
              onChanged: (value) {
                setState(() {
                  _selectedFarmSize = value;
                });
              },
            ),
            SizedBox(height: 3.h),
            _buildDropdownField(
              label: 'Irrigation Type',
              value: _selectedIrrigationType,
              items: _irrigationTypes,
              icon: Icons.water_drop,
              onChanged: (value) {
                setState(() {
                  _selectedIrrigationType = value;
                });
              },
            ),
            SizedBox(height: 4.h),
            _buildCropSelection(),
            SizedBox(height: 6.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: widget.onSkip,
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      side: BorderSide(
                        color: AppTheme.lightTheme.colorScheme.outline,
                      ),
                    ),
                    child: Text(
                      'Skip for now',
                      style:
                      AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _submitProfile,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 2.h),
                      backgroundColor: AppTheme.lightTheme.primaryColor,
                    ),
                    child: Text(
                      'Complete Profile',
                      style:
                      AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
