import 'package:go_router/go_router.dart';

import '../features/auth/welcome_page.dart';
import '../features/auth/signup_email_page.dart';
import '../features/auth/signup_password_page.dart';
import '../features/auth/signup_age_page.dart';
import '../features/auth/signup_gender_page.dart';
import '../features/auth/signup_country_page.dart';
import '../features/auth/signup_topics_page.dart';
import '../features/pin_detail/pin_detail_page.dart';
import '../app_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    /// ───────── AUTH FLOW ─────────
    GoRoute(
      path: '/welcome',
      builder: (_, __) => const WelcomePage(),
    ),
    GoRoute(
      path: '/signup/email',
      builder: (_, __) => const SignupEmailPage(),
    ),
    GoRoute(
      path: '/signup/password',
      builder: (_, __) => const SignupPasswordPage(),
    ),
    GoRoute(
      path: '/signup/age',
      builder: (_, __) => const SignupAgePage(),
    ),
    GoRoute(
      path: '/signup/gender',
      builder: (_, __) => const SignupGenderPage(),
    ),
    GoRoute(
      path: '/signup/country',
      builder: (_, __) => const SignupCountryPage(),
    ),
    GoRoute(
      path: '/signup/topics',
      builder: (_, __) => const SignupTopicsPage(),
    ),

    /// ───────── MAIN APP (BOTTOM NAV INSIDE) ─────────
    GoRoute(
      path: '/app',
      builder: (_, __) => const AppShell(),
    ),

    /// ───────── PIN DETAIL (FULL SCREEN) ─────────
    GoRoute(
      path: '/pin',
      builder: (context, state) {
        final photo = state.extra as Map<String, dynamic>;
        return PinDetailPage(photo: photo);
      },
    ),
  ],
);
