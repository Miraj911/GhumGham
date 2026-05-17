import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../routes/app_routes.dart';
import '../utils/responsive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1100));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _slide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
    Future.delayed(const Duration(milliseconds: 2400), () {
      if (mounted) Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleSize = Responsive.splashTitleSize(context);
    final taglineSize = Responsive.fontSize(context, 15, min: 12, max: 18);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF87CEEB), Color(0xFF5BA3C9), Color(0xFF3D7A6B), Color(0xFF1E4A3A)],
                stops: [0.0, 0.4, 0.7, 1.0],
              ),
            ),
          ),
          CustomPaint(painter: _MountainPainter()),
          FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('घुम\nघाम',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.splashTitle.copyWith(fontSize: titleSize)),
                  SizedBox(height: Responsive.spacing(context, 14)),
                  Text('Get out of your room!',
                      style: AppTextStyles.splashTagline.copyWith(fontSize: taglineSize)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()..color = const Color(0xFF2A5C4E).withOpacity(0.75);
    final path1 = Path()
      ..moveTo(0, size.height * 0.68)
      ..lineTo(size.width * 0.18, size.height * 0.44)
      ..lineTo(size.width * 0.36, size.height * 0.57)
      ..lineTo(size.width * 0.54, size.height * 0.33)
      ..lineTo(size.width * 0.70, size.height * 0.50)
      ..lineTo(size.width * 0.87, size.height * 0.40)
      ..lineTo(size.width, size.height * 0.53)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path1, p1);

    final p2 = Paint()..color = const Color(0xFF1A3D2E).withOpacity(0.55);
    final path2 = Path()
      ..moveTo(0, size.height * 0.82)
      ..lineTo(size.width * 0.14, size.height * 0.68)
      ..lineTo(size.width * 0.28, size.height * 0.76)
      ..lineTo(size.width * 0.48, size.height * 0.60)
      ..lineTo(size.width * 0.63, size.height * 0.73)
      ..lineTo(size.width * 0.80, size.height * 0.65)
      ..lineTo(size.width, size.height * 0.72)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path2, p2);
  }

  @override
  bool shouldRepaint(_) => false;
}
