import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'widgets/platform_screen_template.dart';

class PlatformReportsScreen extends StatelessWidget {
  const PlatformReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Reports',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildReportCard(
              'Sales Report',
              'Detailed sales breakdown across all tenants',
              Icons.bar_chart_rounded,
              AppColors.primary,
            ),
            const SizedBox(height: 16),
            _buildReportCard(
              'Tenant Activity',
              'Growth and churn data for last 30 days',
              Icons.trending_up_rounded,
              AppColors.secondary,
            ),
            const SizedBox(height: 16),
            _buildReportCard(
              'Payment History',
              'Comprehensive transaction logs and failures',
              Icons.currency_rupee_rounded,
              AppColors.success,
            ),
            const SizedBox(height: 16),
            _buildReportCard(
              'Audit Log',
              'System-level changes and administrative actions',
              Icons.assignment_rounded,
              AppColors.foreground,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.foreground.withValues(alpha: 0.03),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColors.foreground.withValues(alpha: 0.5),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: AppColors.foreground,
          ),
        ],
      ),
    );
  }
}
