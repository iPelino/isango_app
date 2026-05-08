import 'package:flutter/material.dart';
import 'package:isango_app/core/theme/app_colors.dart';
import 'package:isango_app/core/theme/app_spacing.dart';
import 'package:isango_app/core/theme/app_text_styles.dart';
import 'package:isango_app/core/theme/app_radii.dart';
import 'package:isango_app/widgets/isango_bottom_navigation.dart';

class SubmitScreen extends StatefulWidget {
  const SubmitScreen({super.key});

  @override
  State<SubmitScreen> createState() => _SubmitScreenState();
}

class _SubmitScreenState extends State<SubmitScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _venueController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _dateController;
  late final TextEditingController _timeController;

  String _selectedCategory = 'Academic';
  String _selectedCampus = 'North Campus';
  bool _dateHasError = false;
  String _dateErrorMessage = '';
  bool _isSubmitting = false;

  final List<String> _categories = [
    'Academic',
    'Social',
    'Sports',
    'Arts & Culture',
  ];
  final List<String> _campuses = [
    'North Campus',
    'South Campus',
    'Downtown Hub',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _venueController = TextEditingController();
    _descriptionController = TextEditingController();
    _dateController = TextEditingController();
    _timeController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _venueController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  bool _isValidFutureDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final today = DateTime.now();
      final todayNoTime = DateTime(today.year, today.month, today.day);
      return date.isAfter(todayNoTime) || date.isAtSameMomentAs(todayNoTime);
    } catch (e) {
      return false;
    }
  }

  void _validateDate() {
    if (_dateController.text.isEmpty) {
      setState(() {
        _dateHasError = false;
        _dateErrorMessage = '';
      });
      return;
    }

    if (!_isValidFutureDate(_dateController.text)) {
      setState(() {
        _dateHasError = true;
        _dateErrorMessage = 'Please select a future date';
      });
    } else {
      setState(() {
        _dateHasError = false;
        _dateErrorMessage = '';
      });
    }
  }

  void _handleSubmit() {
    // Validate title
    if (_titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an event title')),
      );
      return;
    }

    // Validate date
    _validateDate();
    if (_dateController.text.isEmpty) {
      setState(() {
        _dateHasError = true;
        _dateErrorMessage = 'Please select a date';
      });
      return;
    }

    if (_dateHasError) {
      return;
    }

    // Validate time
    if (_timeController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a time')));
      return;
    }

    // Validate venue
    if (_venueController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter a venue')));
      return;
    }

    // Validate description
    if (_descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a description')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    // TODO: Submit event to backend
    Future.delayed(const Duration(seconds: 2), () {
      setState(() => _isSubmitting = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Event submitted for approval!')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mistBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: AppColors.logisticsNavy,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Submit Event',
          style: AppTextStyles.headline.copyWith(
            color: AppColors.logisticsNavy,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.page),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Creator Identity Block
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.paleSignalBlue,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                        ),
                      ],
                      border: Border.all(
                        color: AppColors.paleSignalBlue.withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified_user,
                          size: 18,
                          color: Color(0xFF00164E),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          'Logged in as: ',
                          style: AppTextStyles.body.copyWith(
                            color: const Color(0xFF00164E),
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          'Club Executive (Approved)',
                          style: AppTextStyles.body.copyWith(
                            color: const Color(0xFF00164E),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Photo Upload Section
                  _buildPhotoUploadSection(),
                  const SizedBox(height: AppSpacing.lg),

                  // Event Form
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Event Title
                      _buildTextField(
                        label: 'Event Title',
                        controller: _titleController,
                        hintText: 'e.g. End of Semester Gala',
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Category & Campus Grid
                      Row(
                        children: [
                          Expanded(
                            child: _buildDropdown(
                              label: 'Category',
                              value: _selectedCategory,
                              items: _categories,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _selectedCategory = value);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _buildDropdown(
                              label: 'Campus',
                              value: _selectedCampus,
                              items: _campuses,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _selectedCampus = value);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Venue
                      _buildTextField(
                        label: 'Venue / Location',
                        controller: _venueController,
                        hintText: 'e.g. Student Union, Room 302',
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Date & Time Grid
                      Row(
                        children: [
                          Expanded(child: _buildDateField()),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(child: _buildTimeField()),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),

                      // Description
                      _buildDescriptionField(),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Role Explanation Info Box
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: Color(0xFFF4F3FA),
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      border: Border.all(
                        color: AppColors.softBorder.withOpacity(0.5),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info,
                          color: AppColors.mutedOperationalInk,
                          size: 20,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Only approved roles (Staff, Club Execs) can publish. Attendees can browse, save, and RSVP.',
                            style: AppTextStyles.bodyMuted.copyWith(
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Submit Button
                  ElevatedButton(
                    onPressed: _isSubmitting ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.logisticsNavy,
                      disabledBackgroundColor: AppColors.logisticsNavy
                          .withOpacity(0.5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 4,
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Submit for Approval',
                                style: AppTextStyles.label.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              const Icon(Icons.send, size: 16),
                            ],
                          ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
      bottomNavigationBar: const IsangoBottomNavigation(currentIndex: 2),
    );
  }

  Widget _buildPhotoUploadSection() {
    return GestureDetector(
      onTap: () {
        // TODO: Open file picker
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('File picker functionality to be implemented'),
          ),
        );
      },
      child: Container(
        height: 160,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.softBorder,
            width: 2,
            strokeAlign: BorderSide.strokeAlignOutside,
          ),
          borderRadius: BorderRadius.circular(AppRadii.card),
          color: AppColors.cardWhite,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Color(0xFFF4F3FA),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add_photo_alternate_outlined,
                color: AppColors.mutedOperationalInk,
                size: 24,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Add Image',
              style: AppTextStyles.label.copyWith(
                color: AppColors.logisticsNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'PNG, JPG up to 5MB',
              style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String hintText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: AppColors.mutedOperationalInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.bodyMuted,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: Color(0xFF001142), width: 1),
            ),
            fillColor: AppColors.cardWhite,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 12,
            ),
          ),
          style: AppTextStyles.body,
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.label.copyWith(
            color: AppColors.mutedOperationalInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.softBorder),
            borderRadius: BorderRadius.circular(AppRadii.lg),
          ),
          child: DropdownButton<String>(
            value: value,
            onChanged: onChanged,
            isExpanded: true,
            underline: const SizedBox(),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 12,
                  ),
                  child: Text(item, style: AppTextStyles.body),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: AppTextStyles.label.copyWith(
            color: _dateHasError
                ? AppColors.criticalRed
                : AppColors.mutedOperationalInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        TextField(
          controller: _dateController,
          onChanged: (_) => _validateDate(),
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            hintText: 'Select date',
            hintStyle: AppTextStyles.bodyMuted,
            prefixIcon: Icon(
              Icons.calendar_today,
              color: AppColors.mutedOperationalInk,
              size: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: BorderSide(
                color: _dateHasError
                    ? AppColors.criticalRed
                    : AppColors.softBorder,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: BorderSide(
                color: _dateHasError
                    ? AppColors.criticalRed
                    : AppColors.softBorder,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: BorderSide(
                color: _dateHasError
                    ? AppColors.criticalRed
                    : Color(0xFF001142),
                width: 1,
              ),
            ),
            fillColor: _dateHasError
                ? AppColors.criticalRed.withOpacity(0.1)
                : AppColors.cardWhite,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 12,
            ),
          ),
          style: AppTextStyles.body,
          readOnly: true,
          onTap: () async {
            final selectedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (selectedDate != null) {
              _dateController.text = selectedDate.toString().split(' ')[0];
              _validateDate();
            }
          },
        ),
        if (_dateHasError) ...[
          const SizedBox(height: AppSpacing.xxs),
          Text(
            _dateErrorMessage,
            style: AppTextStyles.bodyMuted.copyWith(
              color: AppColors.criticalRed,
              fontSize: 12,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTimeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Time',
          style: AppTextStyles.label.copyWith(
            color: AppColors.mutedOperationalInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        TextField(
          controller: _timeController,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            hintText: 'Select time',
            hintStyle: AppTextStyles.bodyMuted,
            prefixIcon: Icon(
              Icons.schedule,
              color: AppColors.mutedOperationalInk,
              size: 18,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: Color(0xFF001142), width: 1),
            ),
            fillColor: AppColors.cardWhite,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 12,
            ),
          ),
          style: AppTextStyles.body,
          readOnly: true,
          onTap: () async {
            final selectedTime = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (selectedTime != null) {
              _timeController.text = selectedTime.format(context);
            }
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: AppTextStyles.label.copyWith(
            color: AppColors.mutedOperationalInk,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        TextField(
          controller: _descriptionController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Provide details about what attendees can expect...',
            hintStyle: AppTextStyles.bodyMuted,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: AppColors.softBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadii.lg),
              borderSide: const BorderSide(color: Color(0xFF001142), width: 1),
            ),
            fillColor: AppColors.cardWhite,
            filled: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 12,
            ),
          ),
          style: AppTextStyles.body,
        ),
      ],
    );
  }
}
