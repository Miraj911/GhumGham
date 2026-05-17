import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class EnterNameScreen extends StatefulWidget {
  const EnterNameScreen({super.key});

  @override
  State<EnterNameScreen> createState() => _EnterNameScreenState();
}

class _EnterNameScreenState extends State<EnterNameScreen> {
  final _nameController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _onContinue() async {
    if (_nameController.text.trim().isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() => _loading = false);
    if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);
    final avatarRadius = Responsive.isSmall(context) ? 34.0 : 40.0;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 18, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hp, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Responsive.spacing(context, 20)),
              Center(
                child: Container(
                  width: avatarRadius * 2,
                  height: avatarRadius * 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.orange, AppColors.teal],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.orange.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Icon(Icons.person_outline_rounded,
                      color: Colors.white, size: avatarRadius * 0.95),
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 32)),
              Text('Enter your Name',
                  style: AppTextStyles.heading.copyWith(
                      fontSize: Responsive.fontSize(context, 26, min: 22, max: 30))),
              SizedBox(height: Responsive.spacing(context, 8)),
              const Text('How should we call you?', style: AppTextStyles.label),
              SizedBox(height: Responsive.spacing(context, 28)),
              const Text('Name', style: AppTextStyles.label),
              const SizedBox(height: 8),
              AppTextField(
                controller: _nameController,
                hint: 'Your full name',
                keyboardType: TextInputType.name,
                prefixIcon: const Icon(Icons.badge_outlined,
                    size: 18, color: AppColors.subtext),
                onChanged: (_) => setState(() {}),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Continue',
                onPressed: _nameController.text.trim().isNotEmpty
                    ? _onContinue
                    : null,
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
