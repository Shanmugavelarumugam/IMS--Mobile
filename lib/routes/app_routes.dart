import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../presentation/screens/auth/login_screen.dart';

import '../presentation/screens/tenant/tenant_main_layout.dart';
import '../presentation/screens/dashboard/dashboard_screen.dart';

import '../presentation/screens/platform/platform_main_layout.dart';
import '../presentation/screens/platform/platform_dashboard_screen.dart';
import '../presentation/screens/platform/tenants_screen.dart';
import '../presentation/screens/platform/plans_screen.dart';
import '../presentation/screens/platform/revenue_screen.dart';
import '../presentation/screens/platform/profile_screen.dart';
import '../presentation/screens/platform/transactions_screen.dart';
import '../presentation/screens/platform/platform_reports_screen.dart';
import '../presentation/screens/platform/platform_users_screen.dart';
import '../presentation/screens/platform/support_tools_screen.dart';
import '../presentation/screens/platform/platform_settings_screen.dart';
import '../presentation/screens/platform/about_app_screen.dart';

import '../presentation/screens/placeholder_screen.dart';

class AppRoutes {
  static const String login = '/login';

  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final platformScaffoldKey = GlobalKey<ScaffoldState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: login,
    routes: [
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),

      // ---------------------------------------------------------
      // TENANT FLOW
      // ---------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return TenantMainLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/t/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/t/products',
                builder: (context, state) => const PlaceholderScreen(title: 'Products'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/t/billing',
                builder: (context, state) => const PlaceholderScreen(title: 'Billing'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/t/reports',
                builder: (context, state) => const PlaceholderScreen(title: 'Reports'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/t/profile',
                builder: (context, state) => const PlaceholderScreen(title: 'Profile'),
              ),
            ],
          ),
        ],
      ),

      // ---------------------------------------------------------
      // PLATFORM FLOW
      // ---------------------------------------------------------
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return PlatformMainLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/p/dashboard',
                builder: (context, state) => const PlatformDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/p/tenants',
                builder: (context, state) => const TenantsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/p/plans',
                builder: (context, state) => const PlansScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/p/revenue',
                builder: (context, state) => const RevenueScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/p/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // ---------------------------------------------------------
      // PLATFORM OTHER ROUTES
      // ---------------------------------------------------------
      GoRoute(path: '/p/transactions', builder: (context, state) => const TransactionsScreen()),
      GoRoute(path: '/p/reports', builder: (context, state) => const PlatformReportsScreen()),
      GoRoute(path: '/p/users', builder: (context, state) => const PlatformUsersScreen()),
      GoRoute(path: '/p/roles', builder: (context, state) => const RolesPermissionsScreen()),
      GoRoute(path: '/p/support', builder: (context, state) => const SupportToolsScreen()),
      GoRoute(path: '/p/notifications', builder: (context, state) => const SystemNotificationsScreen()),
      GoRoute(path: '/p/alerts', builder: (context, state) => const AlertsScreen()),
      GoRoute(path: '/p/settings', builder: (context, state) => const PlatformSettingsScreen()),
      GoRoute(path: '/p/domain', builder: (context, state) => const DomainSettingsScreen()),
      GoRoute(path: '/p/payment-gateway', builder: (context, state) => const PaymentGatewayScreen()),
      GoRoute(path: '/p/theme', builder: (context, state) => const ThemeSettingsScreen()),
      GoRoute(path: '/p/help', builder: (context, state) => const HelpDocScreen()),
      GoRoute(path: '/p/contact', builder: (context, state) => const ContactSupportScreen()),
      GoRoute(path: '/p/about', builder: (context, state) => const AboutAppScreen()),
    ],
  );
}
