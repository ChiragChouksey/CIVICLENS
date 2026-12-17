import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../features/about/about_page.dart';
import '../../features/app_shell.dart';
import '../../features/auth/sign_in_page.dart';
import '../../features/contact/contact_page.dart';
import '../../features/dashboard/dashboard_page.dart';
import '../../features/landing/landing_page.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/profile/profile_page.dart';
import '../../features/reports/create_report_page.dart';
import '../../features/reports/report_detail_page.dart';
import '../../features/reports/reports_page.dart';
import '../../features/settings/settings_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final authed = client.auth.isAuthenticated;
      final loc = state.matchedLocation;
      final needsAuth = loc.startsWith('/app');
      if (needsAuth && !authed) return '/sign-in';
      return null;
    },
    routes: [
      GoRoute(path: '/', builder: (_, _) => const LandingPage()),
      GoRoute(path: '/about', builder: (_, _) => const AboutPage()),
      GoRoute(path: '/contact', builder: (_, _) => const ContactPage()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingPage()),
      GoRoute(path: '/sign-in', builder: (_, _) => const SignInPage()),
      ShellRoute(
        builder: (_, _, child) => AppShell(child: child),
        routes: [
          GoRoute(path: '/app', builder: (_, _) => const DashboardPage()),
          GoRoute(
            path: '/app/reports',
            builder: (_, _) => const ReportsPage(),
          ),
          GoRoute(
            path: '/app/reports/new',
            builder: (_, _) => const CreateReportPage(),
          ),
          GoRoute(
            path: '/app/reports/:id',
            builder: (_, state) => ReportDetailPage(
              id: int.parse(state.pathParameters['id']!),
            ),
          ),
          GoRoute(
            path: '/app/profile',
            builder: (_, _) => const ProfilePage(),
          ),
          GoRoute(
            path: '/app/settings',
            builder: (_, _) => const SettingsPage(),
          ),
        ],
      ),
    ],
  );
});
