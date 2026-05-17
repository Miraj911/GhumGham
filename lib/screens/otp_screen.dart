import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class OTPScreen extends StatefulWidget {
  final String phone;
  const OTPScreen({super.key, required this.phone});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  static const _resendSeconds = 30;
  int _secondsLeft = _resendSeconds;
  Timer? _timer;
  bool _loading = false;
  bool _error = false;
  String _otp = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft <= 0) {
        _timer?.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _onCompleted(String otp) => setState(() { _otp = otp; _error = false; });

  void _onVerify() async {
    if (_otp.length < 4) return;
    setState(() { _loading = true; _error = false; });
    await Future.delayed(const Duration(milliseconds: 900));
    if (_otp == '1234') {
      if (mounted) Navigator.pushNamed(context, AppRoutes.enterName);
    } else {
      setState(() { _loading = false; _error = true; });
    }
  }

  String get _timerLabel {
    final mm = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final ss = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$mm:$ss';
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
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: AppColors.text),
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
                child: const Icon(Icons.sms_outlined, color: AppColors.orange, size: 30),
              ),
              SizedBox(height: Responsive.spacing(context, 20)),
              Text('Enter OTP',
                  style: AppTextStyles.heading.copyWith(
                      fontSize: Responsive.fontSize(context, 26, min: 22, max: 30))),
              SizedBox(height: Responsive.spacing(context, 8)),
              Text('Check your inbox for the 4-digit code\nsent to ${widget.phone}',
                  style: AppTextStyles.label),
              SizedBox(height: Responsive.spacing(context, 36)),
              // Responsive OTP boxes
              OTPInputRow(onCompleted: _onCompleted, boxSize: Responsive.otpBoxSize(context)),
              const SizedBox(height: 16),
              if (_error)
                Center(
                  child: Text('Incorrect! Try again.',
                      style: AppTextStyles.caption.copyWith(color: AppColors.error)),
                ),
              const SizedBox(height: 12),
              Center(
                child: _secondsLeft > 0
                    ? Text('Resend code in $_timerLabel', style: AppTextStyles.caption)
                    : TextButton(
                        onPressed: _startTimer,
                        child: const Text('Resend Code',
                            style: TextStyle(color: AppColors.orange, fontWeight: FontWeight.w600)),
                      ),
              ),
              const Spacer(),
              PrimaryButton(
                label: 'Verify OTP',
                onPressed: _otp.length == 4 ? _onVerify : null,
                loading: _loading,
              ),
              SizedBox(height: Responsive.spacing(context, 16)),
              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Didn't receive code? ",
                    style: AppTextStyles.caption,
                    children: [
                      WidgetSpan(
                        child: GestureDetector(
                          onTap: _startTimer,
                          child: const Text('Resend',
                              style: TextStyle(
                                  color: AppColors.orange, fontWeight: FontWeight.w600, fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
            ],
          ),
        ),
      ),
    );
  }
}
