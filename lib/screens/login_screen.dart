import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _onContinue() async {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    setState(() => _loading = false);
    if (mounted) Navigator.pushNamed(context, AppRoutes.otp, arguments: phone);
  }

  @override
  Widget build(BuildContext context) {
    final hp = Responsive.hPadding(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _HeroBanner(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: hp, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Continue with\nPhone number',
                        style: AppTextStyles.heading.copyWith(
                            fontSize: Responsive.fontSize(context, 26, min: 22, max: 30))),
                    SizedBox(height: Responsive.spacing(context, 6)),
                    const Text("We'll send you a verification code.",
                        style: AppTextStyles.label),
                    SizedBox(height: Responsive.spacing(context, 28)),
                    const Text('Mobile Number', style: AppTextStyles.label),
                    const SizedBox(height: 8),
                    AppTextField(
                      controller: _phoneController,
                      hint: 'Phone Number',
                      keyboardType: TextInputType.phone,
                      prefixIcon: const Padding(
                        padding: EdgeInsets.all(14),
                        child: Text('🇦🇺 +61', style: TextStyle(fontSize: 14)),
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 24)),
                    PrimaryButton(label: 'Continue', onPressed: _onContinue, loading: _loading),
                    SizedBox(height: Responsive.spacing(context, 28)),
                    Row(children: [
                      const Expanded(child: Divider(color: AppColors.border)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text('or', style: AppTextStyles.label),
                      ),
                      const Expanded(child: Divider(color: AppColors.border)),
                    ]),
                    SizedBox(height: Responsive.spacing(context, 20)),
                    _SocialButton(
                      label: 'Continue with Google',
                      icon: _googleIcon,
                    ),
                    const SizedBox(height: 12),
                    _SocialButton(
                      label: 'Continue with Apple',
                      icon: const Icon(Icons.apple, size: 20),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.forgotPassword),
                        child: const Text('Forgot Password?',
                            style: TextStyle(color: AppColors.orange, fontSize: 13)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: Responsive.heroBannerHeight(context),
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.teal, AppColors.orange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          CustomPaint(painter: _WavePainter(), size: Size.infinite),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('घुम घाम',
                    style: TextStyle(
                      fontSize: Responsive.fontSize(context, 34, min: 26, max: 42),
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: -1,
                    )),
                const SizedBox(height: 4),
                const Text('Join events near you',
                    style: TextStyle(color: Colors.white70, fontSize: 13, letterSpacing: 0.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.08);
    final path = Path()
      ..moveTo(0, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.25, size.height * 0.4, size.width * 0.5, size.height * 0.6)
      ..quadraticBezierTo(size.width * 0.75, size.height * 0.8, size.width, size.height * 0.6)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}

final _googleIcon = SizedBox(
  width: 20,
  height: 20,
  child: CustomPaint(painter: _GoogleIconPainter()),
);

class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;
    canvas.drawCircle(center, r, Paint()..color = const Color(0xFF4285F4));
    canvas.drawCircle(center, r * 0.7, Paint()..color = Colors.white);
    canvas.drawRect(
      Rect.fromCenter(center: Offset(center.dx + r * 0.1, center.dy), width: r * 0.9, height: r * 0.4),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(_) => false;
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Widget icon;

  const _SocialButton({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
        boxShadow: const [BoxShadow(color: AppColors.cardShadow, blurRadius: 4, offset: Offset(0, 1))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 10),
          Text(label, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
