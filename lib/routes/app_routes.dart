import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/otp_screen.dart';
import '../screens/enter_name_screen.dart';
import '../screens/home_screen.dart';
import '../screens/event_detail_screen.dart';
import '../screens/create_event_screen.dart';
import '../screens/profile_screen.dart';
import '../models/event.dart';

class AppRoutes {
  AppRoutes._();

  static const splash = '/';
  static const login = '/login';
  static const forgotPassword = '/forgot-password';
  static const otp = '/otp';
  static const enterName = '/enter-name';
  static const home = '/home';
  static const eventDetail = '/event-detail';
  static const createEvent = '/create-event';
  static const profile = '/profile';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fade(const SplashScreen());
      case login:
        return _slide(const LoginScreen());
      case forgotPassword:
        return _slide(const ForgotPasswordScreen());
      case otp:
        final phone = settings.arguments as String? ?? '';
        return _slide(OTPScreen(phone: phone));
      case enterName:
        return _slide(const EnterNameScreen());
      case home:
        return _fade(const HomeScreen());
      case eventDetail:
        final event = settings.arguments as Event;
        return _slide(EventDetailScreen(event: event));
      case createEvent:
        return _slide(const CreateEventScreen());
      case profile:
        return _slide(const ProfileScreen());
      default:
        return _fade(const SplashScreen());
    }
  }

  static PageRoute _fade(Widget page) => PageRouteBuilder(
        pageBuilder: (_, _, _) => page,
        transitionsBuilder: (_, anim, _, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      );

  static PageRoute _slide(Widget page) => PageRouteBuilder(
        pageBuilder: (_, _, _) => page,
        transitionsBuilder: (_, anim, _, child) => SlideTransition(
          position: Tween<Offset>(
                  begin: const Offset(1, 0), end: Offset.zero)
              .animate(
                  CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 320),
      );
}
