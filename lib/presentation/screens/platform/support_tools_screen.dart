import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'widgets/platform_screen_template.dart';

class SupportToolsScreen extends StatelessWidget {
  const SupportToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Support Tools',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildToolCard('System Logs', 'View real-time application logs and errors', Icons.terminal_rounded),
            const SizedBox(height: 16),
            _buildToolCard('Tenant Debugger', 'Analyze specific tenant configurations', Icons.bug_report_rounded),
            const SizedBox(height: 16),
            _buildToolCard('Database Manager', 'Safe query execution and maintenance', Icons.storage_rounded),
            const SizedBox(height: 16),
            _buildToolCard('Cache Clear', 'Flush system-wide or regional caches', Icons.cached_rounded),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: -0.5)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              foregroundColor: AppColors.primary,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Launch', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class SystemNotificationsScreen extends StatelessWidget {
  const SystemNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'System Notifications',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 5,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Broadcast to All Tenants', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('01 Mar 26', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Scheduled maintenance for the platform will take place this Sunday from 2 AM to 4 AM.', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.6), fontSize: 13, height: 1.4)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                      child: const Text('PLATFORM WIDE', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 9)),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
      actions: [
        IconButton(icon: const Icon(Icons.add_rounded, color: AppColors.primary), onPressed: () {}),
      ],
    );
  }
}

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'System Alerts',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 3,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final isCritical = index == 0;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: (isCritical ? AppColors.destructive : AppColors.warning).withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: (isCritical ? AppColors.destructive : AppColors.warning).withValues(alpha: 0.1)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(isCritical ? Icons.error_rounded : Icons.warning_rounded, color: isCritical ? AppColors.destructive : AppColors.warning),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(isCritical ? 'Critical System Error' : 'Memory Usage High', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(isCritical ? 'Service "BillingAPI" is unresponsive on node-2.' : 'System memory reached 85% capacity.', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.7), fontSize: 12, height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
