import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _detailsController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _nameController.text.trim().isNotEmpty &&
      _locationController.text.trim().isNotEmpty;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.orange)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 6, minute: 0),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.orange)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _startTime = picked);
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 15, minute: 0),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.orange)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _endTime = picked);
  }

  void _onCreate() async {
    if (!_isValid) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _loading = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Event created successfully! 🎉'),
          backgroundColor: AppColors.teal,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    }
  }

  String get _dateTimeLabel {
    if (_selectedDate == null) return 'Date & Time';
    final d = _selectedDate!;
    final dateStr = '${d.day}/${d.month}/${d.year}';
    final start = _startTime?.format(context) ?? '';
    final end = _endTime?.format(context) ?? '';
    if (start.isEmpty) return dateStr;
    return '$dateStr  $start${end.isNotEmpty ? ' → $end' : ''}';
  }

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, size: 20, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Create Event',
            style: TextStyle(
                fontSize: Responsive.fontSize(context, 17, min: 15, max: 19))),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: hp, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Responsive.spacing(context, 8)),

              const Text('Event Name', style: AppTextStyles.label),
              const SizedBox(height: 8),
              AppTextField(
                controller: _nameController,
                hint: 'e.g. Fishing Trip to Wollongong',
                prefixIcon: const Icon(Icons.event_outlined,
                    size: 18, color: AppColors.subtext),
                onChanged: (_) => setState(() {}),
              ),
              SizedBox(height: Responsive.spacing(context, 16)),

              const Text('Location', style: AppTextStyles.label),
              const SizedBox(height: 8),
              AppTextField(
                controller: _locationController,
                hint: 'Where is it happening?',
                prefixIcon: const Icon(Icons.location_on_outlined,
                    size: 18, color: AppColors.subtext),
                onChanged: (_) => setState(() {}),
              ),
              SizedBox(height: Responsive.spacing(context, 16)),

              const Text('Date & Time', style: AppTextStyles.label),
              const SizedBox(height: 8),
              _DateTimeRow(
                label: _dateTimeLabel,
                hasDate: _selectedDate != null,
                onDateTap: _pickDate,
                onStartTap: _pickStartTime,
                onEndTap: _pickEndTime,
              ),
              SizedBox(height: Responsive.spacing(context, 16)),

              const Text('Add more details', style: AppTextStyles.label),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: TextField(
                  controller: _detailsController,
                  minLines: 6,
                  maxLines: 12,
                  style: AppTextStyles.body,
                  decoration: const InputDecoration(
                    hintText: 'Describe your event — what to bring, what to expect...',
                    hintStyle: AppTextStyles.label,
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(14),
                    filled: false,
                  ),
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 32)),

              if (_nameController.text.trim().isNotEmpty)
                _PreviewCard(
                  name: _nameController.text,
                  location: _locationController.text,
                  details: _detailsController.text,
                  dateLabel: _dateTimeLabel,
                ),

              SizedBox(height: Responsive.spacing(context, 24)),
              PrimaryButton(
                label: 'Create',
                onPressed: _isValid ? _onCreate : null,
                loading: _loading,
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateTimeRow extends StatelessWidget {
  final String label;
  final bool hasDate;
  final VoidCallback onDateTap;
  final VoidCallback onStartTap;
  final VoidCallback onEndTap;

  const _DateTimeRow({
    required this.label,
    required this.hasDate,
    required this.onDateTap,
    required this.onStartTap,
    required this.onEndTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onDateTap,
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: hasDate ? AppColors.orange : AppColors.border,
                  width: hasDate ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 16,
                      color: hasDate ? AppColors.orange : AppColors.subtext),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      label,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 13,
                        color: hasDate ? AppColors.text : AppColors.subtext,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        _TimeButton(icon: Icons.access_time, onTap: onStartTap),
        const SizedBox(width: 6),
        _TimeButton(icon: Icons.access_time_filled, onTap: onEndTap),
      ],
    );
  }
}

class _TimeButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _TimeButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: AppColors.subtext, size: 18),
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final String name;
  final String location;
  final String details;
  final String dateLabel;

  const _PreviewCard({
    required this.name,
    required this.location,
    required this.details,
    required this.dateLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Preview', style: AppTextStyles.label),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: AppTextStyles.subheading.copyWith(fontSize: 16)),
              if (location.isNotEmpty) ...[
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on_outlined,
                      size: 13, color: AppColors.subtext),
                  const SizedBox(width: 3),
                  Flexible(child: Text(location, style: AppTextStyles.caption)),
                ]),
              ],
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 13, color: AppColors.subtext),
                const SizedBox(width: 3),
                Flexible(child: Text(dateLabel, style: AppTextStyles.caption)),
              ]),
              if (details.trim().isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(details,
                    style: AppTextStyles.body.copyWith(fontSize: 13),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
