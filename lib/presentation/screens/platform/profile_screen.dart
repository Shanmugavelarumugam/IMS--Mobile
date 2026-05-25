import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. IMMERSIVE HEADER STACK
          SliverAppBar(
            expandedHeight: 280,
            collapsedHeight: 80,
            pinned: true,
            stretch: true,
            elevation: 0,
            backgroundColor: AppColors.primary,
            centerTitle: true,
            title: const Text('Profile Settings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
            leading: IconButton(
              icon: const Icon(Icons.menu_rounded, color: Colors.white),
              onPressed: () => AppRoutes.platformScaffoldKey.currentState?.openDrawer(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient Background
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, Color(0xFF0D9488), Color(0xFF14B8A6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  // Abstract Shapes/Decor (Optional)
                  Positioned(
                    top: -50,
                    right: -50,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.05), shape: BoxShape.circle),
                    ),
                  ),
                  // Profile Info
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 60),
                      Container(
                        width: 110,
                        height: 110,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2), 
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Center(
                            child: Text('SA', style: TextStyle(color: AppColors.primary, fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: -1.5)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Super Admin', 
                        style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -0.5)
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'admin@viyon.com', 
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.w600)
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 2. SETTINGS CONTENT
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -24), // Overlap effect
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  children: [
                    // Premium Floating Action Bar
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.04), blurRadius: 24, offset: const Offset(0, 12))],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildQuickAction(Icons.edit_rounded, 'Edit'),
                          _buildQuickAction(Icons.verified_user_rounded, 'Verify'),
                          _buildQuickAction(Icons.share_rounded, 'Share'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Security Group
                    _buildSettingsGroup('Account Security', [
                      _SettingsTile(
                        icon: Icons.lock_outline_rounded, 
                        title: 'Password Management', 
                        subtitle: 'Last updated 3 weeks ago',
                        color: AppColors.primary,
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.fingerprint_rounded, 
                        title: 'Biometric Login', 
                        subtitle: 'Use FaceID or Fingerprint',
                        hasSwitch: true,
                        switchValue: true,
                        onSwitch: (v) {},
                      ),
                      _SettingsTile(
                        icon: Icons.shield_moon_rounded, 
                        title: 'Two-Step Verification', 
                        subtitle: 'Active Protection',
                        color: AppColors.success,
                        onTap: () {},
                      ),
                    ]),

                    // Preferences Group
                    _buildSettingsGroup('User Preferences', [
                      _SettingsTile(
                        icon: Icons.notifications_active_rounded, 
                        title: 'Push Notifications', 
                        subtitle: 'System & Tenant alerts',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.translate_rounded, 
                        title: 'Language', 
                        subtitle: 'English (United States)',
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.dark_mode_rounded, 
                        title: 'Dark Mode', 
                        subtitle: 'OLED Black Theme',
                        hasSwitch: true,
                        switchValue: false,
                        onSwitch: (v) {},
                      ),
                    ]),

                    // Support Group
                    _buildSettingsGroup('Support & Feedback', [
                      _SettingsTile(
                        icon: Icons.help_center_rounded, 
                        title: 'Help Documents', 
                        onTap: () {},
                      ),
                      _SettingsTile(
                        icon: Icons.bug_report_rounded, 
                        title: 'Report a Failure', 
                        color: AppColors.warning,
                        onTap: () {},
                      ),
                    ]),

                    const SizedBox(height: 32),

                    // Modern Logout Button
                    InkWell(
                      onTap: () => context.go('/login'),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: AppColors.destructive.withValues(alpha: 0.1)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.power_settings_new_rounded, color: AppColors.destructive, size: 24),
                            const SizedBox(width: 12),
                            const Text(
                              'Sign Out Securely', 
                              style: TextStyle(color: AppColors.destructive, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: -0.5)
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.08), shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.6), fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSettingsGroup(String title, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 16),
          child: Text(
            title.toUpperCase(), 
            style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.35), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.5)
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 20, offset: const Offset(0, 8))],
          ),
          child: Column(children: tiles),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Color? color;
  final bool hasSwitch;
  final bool switchValue;
  final ValueChanged<bool>? onSwitch;
  final VoidCallback? onTap;

  const _SettingsTile({required this.icon, required this.title, this.subtitle, this.color, this.hasSwitch = false, this.switchValue = false, this.onSwitch, this.onTap});

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? AppColors.foreground.withValues(alpha: 0.8);
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: activeColor.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(16)),
        child: Icon(icon, color: activeColor, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, letterSpacing: -0.2)),
      subtitle: subtitle != null ? Text(subtitle!, style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 12, fontWeight: FontWeight.w600)) : null,
      trailing: hasSwitch 
        ? Switch(
            value: switchValue, 
            onChanged: onSwitch,
            activeColor: AppColors.primary,
            activeTrackColor: AppColors.primary.withValues(alpha: 0.2),
          )
        : Icon(Icons.chevron_right_rounded, color: AppColors.foreground.withValues(alpha: 0.15)),
    );
  }
}
