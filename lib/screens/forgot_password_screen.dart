import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _controller = TextEditingController();
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onSend() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    setState(() { _loading = false; _sent = true; });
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
              SizedBox(height: Responsive.spacing(context, 12)),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.lock_reset_rounded,
                    color: AppColors.orange, size: 30),
              ),
              SizedBox(height: Responsive.spacing(context, 20)),
              Text('Forgot\nPassword?',
                  style: AppTextStyles.heading.copyWith(
                      fontSize: Responsive.fontSize(context, 26, min: 22, max: 30))),
              SizedBox(height: Responsive.spacing(context, 8)),
              const Text('Enter your phone number to get a reset link.',
                  style: AppTextStyles.label),
              SizedBox(height: Responsive.spacing(context, 32)),
              const Text('Phone Number', style: AppTextStyles.label),
              const SizedBox(height: 8),
              AppTextField(
                controller: _controller,
                hint: 'Enter your number',
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_outlined,
                    size: 18, color: AppColors.subtext),
              ),
              const SizedBox(height: 8),
              if (_sent)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline,
                          color: AppColors.teal, size: 16),
                      const SizedBox(width: 8),
                      Text('Reset link sent!',
                          style: AppTextStyles.caption
                              .copyWith(color: AppColors.teal)),
                    ],
                  ),
                ),
              SizedBox(height: Responsive.spacing(context, 24)),
              PrimaryButton(
                label: 'Send Reset Link',
                onPressed: _sent ? null : _onSend,
                loading: _loading,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, AppRoutes.login),
                  child: const Text('Back to Login',
                      style: TextStyle(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w600,
                          fontSize: 14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
