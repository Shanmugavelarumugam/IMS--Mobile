import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';

class PlatformDrawer extends StatelessWidget {
  const PlatformDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final String currentPath = GoRouterState.of(context).uri.path;

    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(32)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                physics: const BouncingScrollPhysics(),
                children: [
                  _buildSectionLabel('System / Platform'),
                  _buildDrawerItem(context, Icons.dashboard_rounded, 'Dashboard', '/p/dashboard', currentPath, isGo: true),
                  _buildDrawerItem(context, Icons.business_rounded, 'All Tenants', '/p/tenants', currentPath, isGo: true),
                  _buildDrawerItem(context, Icons.card_membership_rounded, 'Subscription Plans', '/p/plans', currentPath, isGo: true),
                  
                  const Divider(height: 32),
                  
                  _buildSectionLabel('Management'),
                  _buildDrawerItem(context, Icons.analytics_rounded, 'Analytics', '/p/revenue', currentPath, isGo: true),
                  _buildDrawerItem(context, Icons.receipt_long_rounded, 'Transactions / Payments', '/p/transactions', currentPath),
                  _buildDrawerItem(context, Icons.description_rounded, 'Reports', '/p/reports', currentPath),

                  const Divider(height: 32),
                  
                  _buildSectionLabel('Admin Control'),
                  _buildDrawerItem(context, Icons.manage_accounts_rounded, 'Platform Users', '/p/users', currentPath),
                  _buildDrawerItem(context, Icons.security_rounded, 'Roles & Permissions', '/p/roles', currentPath),
                  _buildDrawerItem(context, Icons.build_rounded, 'Support Tools', '/p/support', currentPath),

                  const Divider(height: 32),
                  
                  _buildSectionLabel('Notifications'),
                  _buildDrawerItem(context, Icons.notifications_active_rounded, 'System Notifications', '/p/notifications', currentPath),
                  _buildDrawerItem(context, Icons.warning_amber_rounded, 'Alerts', '/p/alerts', currentPath),

                  const Divider(height: 32),
                  
                  _buildSectionLabel('Settings'),
                  _buildDrawerItem(context, Icons.settings_rounded, 'Platform Settings', '/p/settings', currentPath),
                  _buildDrawerItem(context, Icons.language_rounded, 'Domain Settings', '/p/domain', currentPath),
                  _buildDrawerItem(context, Icons.credit_card_rounded, 'Payment Gateway', '/p/payment-gateway', currentPath),
                  _buildDrawerItem(context, Icons.palette_rounded, 'Theme Settings', '/p/theme', currentPath),

                  const Divider(height: 32),
                  
                  _buildSectionLabel('Others'),
                  _buildDrawerItem(context, Icons.menu_book_rounded, 'Help / Documentation', '/p/help', currentPath),
                  _buildDrawerItem(context, Icons.contact_support_rounded, 'Contact Support', '/p/contact', currentPath),
                  _buildDrawerItem(context, Icons.info_outline_rounded, 'About App', '/p/about', currentPath),
                  
                  const Divider(height: 32),

                  ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.destructive.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.logout_rounded, color: AppColors.destructive, size: 20),
                    ),
                    title: const Text(
                      'Sign Out',
                      style: TextStyle(color: AppColors.destructive, fontWeight: FontWeight.bold),
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    onTap: () {
                      context.pop();
                      context.go('/login');
                    },
                  ),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border(bottom: BorderSide(color: AppColors.foreground.withValues(alpha: 0.05))),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: const Center(
              child: Text(
                'SA',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Super Admin',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.foreground, letterSpacing: -0.5),
                ),
                Text(
                  'admin@viyon.com',
                  style: TextStyle(fontSize: 13, color: AppColors.foreground.withValues(alpha: 0.6)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 8, top: 8),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: AppColors.foreground.withValues(alpha: 0.4),
          fontWeight: FontWeight.bold,
          fontSize: 11,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, String route, String currentPath, {bool isGo = false}) {
    final bool isActive = currentPath == route;

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: ListTile(
        leading: Icon(
          icon, 
          color: isActive ? AppColors.primary : AppColors.foreground.withValues(alpha: 0.7), 
          size: 22
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? AppColors.primary : AppColors.foreground, 
            fontWeight: isActive ? FontWeight.bold : FontWeight.w600, 
            fontSize: 14
          ),
        ),
        selected: isActive,
        selectedTileColor: AppColors.primary.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: () {
          context.pop(); // Close drawer
          if (!isActive) {
            if (isGo) {
              context.go(route);
            } else {
              context.push(route);
            }
          }
        },
        hoverColor: AppColors.primary.withValues(alpha: 0.05),
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      ),
    );
  }
}
