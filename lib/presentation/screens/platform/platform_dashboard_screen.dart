import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../routes/app_routes.dart';

class PlatformDashboardScreen extends StatelessWidget {
  const PlatformDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 12.0, bottom: 120.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Welcome Header
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AppColors.foreground.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: const Center(child: Text('👋', style: TextStyle(fontSize: 24))),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Good Morning, Admin', style: TextStyle(color: AppColors.foreground, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                    Text('Here is what\'s happening today', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 13, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 28),

            // 1. TOP SUMMARY CARDS
            _buildSummaryCards(context),
            const SizedBox(height: 24),

            // 2. REVENUE CHART
            _buildSectionHeader('Revenue Overview', 'Last 7 Days', actionText: 'Details'),
            const SizedBox(height: 16),
            _buildRevenueChart(),
            const SizedBox(height: 32),

            // 3. TENANT GROWTH CHART
            _buildSectionHeader('Tenant Growth', 'New tenants joining'),
            const SizedBox(height: 16),
            _buildGrowthChart(),
            const SizedBox(height: 32),

            // 4. ALERTS / NOTIFICATIONS
            _buildAlerts(),
            const SizedBox(height: 32),
            
            // 5. RECENT ACTIVITY
            _buildSectionHeader('Recent Activity', 'Latest system events'),
            const SizedBox(height: 16),
            _buildRecentActivity(),
            const SizedBox(height: 32),

            // 6. QUICK TENANT LIST
            _buildSectionHeader('Recent Tenants', 'Latest registrations'),
            const SizedBox(height: 16),
            _buildQuickTenantList(),
            const SizedBox(height: 32),

            // 7. QUICK ACTION BUTTONS
            _buildSectionHeader('Quick Actions', 'Frequent tasks'),
            const SizedBox(height: 16),
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Overview', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.bold, fontSize: 17)),
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: AppColors.foreground),
        onPressed: () => AppRoutes.platformScaffoldKey.currentState?.openDrawer(),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.notifications_outlined, color: AppColors.foreground, size: 26),
                Positioned(
                  right: 2,
                  top: 2,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: AppColors.destructive, shape: BoxShape.circle, border: Border.all(color: AppColors.background, width: 2)),
                  ),
                )
              ],
            ),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, {String? actionText}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.foreground, letterSpacing: -0.5)),
            const SizedBox(height: 2),
            Text(subtitle, style: TextStyle(fontSize: 13, color: AppColors.foreground.withValues(alpha: 0.5), fontWeight: FontWeight.w500)),
          ],
        ),
        if (actionText != null)
          Text(actionText, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
      ],
    );
  }

  Widget _buildSummaryCards(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 800 ? 4 : (constraints.maxWidth > 500 ? 3 : 2);
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero, // Removes default flutter grid padding
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.35, // Wider aspect ratio for sleeker cards on modern phones
          children: const [
            _StatCard(title: 'Tenants', value: '120', icon: Icons.business_rounded, color: AppColors.primary, trend: '+12%'),
            _StatCard(title: 'Active Plans', value: '95', icon: Icons.verified_rounded, color: AppColors.success, trend: '+5%'),
            _StatCard(title: 'Revenue', value: '₹2.5M', icon: Icons.account_balance_wallet_rounded, color: AppColors.secondary, trend: '+18%'),
            _StatCard(title: 'Users', value: '1.2k', icon: Icons.people_alt_rounded, color: AppColors.accent, trend: '+2%'),
          ],
        );
      }
    );
  }

  Widget _buildRevenueChart() {
    return Container(
      height: 240,
      padding: const EdgeInsets.only(top: 24, bottom: 16, left: 16, right: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.04), blurRadius: 24, offset: const Offset(0, 12))
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true, 
            drawVerticalLine: false, 
            getDrawingHorizontalLine: (value) => FlLine(color: AppColors.foreground.withValues(alpha: 0.05), strokeWidth: 1, dashArray: [4, 4])
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => Text('${value.toInt()}', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 11, fontWeight: FontWeight.bold)),
              )
            ),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
                  if (value.toInt() >= 0 && value.toInt() < days.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Text(days[value.toInt()], style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 11, fontWeight: FontWeight.bold)),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 30), FlSpot(1, 40), FlSpot(2, 35), FlSpot(3, 60), FlSpot(4, 45), FlSpot(5, 70), FlSpot(6, 90),
              ],
              isCurved: true,
              color: AppColors.primary,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [AppColors.primary.withValues(alpha: 0.2), AppColors.primary.withValues(alpha: 0.0)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                )
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrowthChart() {
    return Container(
      height: 200,
      padding: const EdgeInsets.only(top: 24, bottom: 16, left: 16, right: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.secondary.withValues(alpha: 0.04), blurRadius: 24, offset: const Offset(0, 12))
        ],
      ),
      child: BarChart(
        BarChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May'];
                  if (value.toInt() >= 0 && value.toInt() < months.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Text(months[value.toInt()], style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 11, fontWeight: FontWeight.bold)),
                    );
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 10, color: AppColors.secondary, width: 14, borderRadius: BorderRadius.circular(6))]),
            BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 15, color: AppColors.secondary, width: 14, borderRadius: BorderRadius.circular(6))]),
            BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 12, color: AppColors.secondary, width: 14, borderRadius: BorderRadius.circular(6))]),
            BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 20, color: AppColors.secondary, width: 14, borderRadius: BorderRadius.circular(6))]),
            BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 25, color: AppColors.primary, width: 14, borderRadius: BorderRadius.circular(6))]),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {'icon': Icons.business_rounded, 'title': 'ABC Pharmacy created', 'time': 'Just now', 'color': AppColors.primary},
      {'icon': Icons.arrow_upward_rounded, 'title': 'XYZ Mall upgraded to Pro', 'time': '1h ago', 'color': AppColors.success},
      {'icon': Icons.currency_rupee_rounded, 'title': 'Payment received ₹999', 'time': '3h ago', 'color': AppColors.secondary},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: activities.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isLast = index == activities.length - 1;
          
          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: (item['color'] as Color).withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: Icon(item['icon'] as IconData, color: item['color'] as Color, size: 18),
                ),
                title: Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                trailing: Text(item['time'] as String, style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 11, fontWeight: FontWeight.bold)),
              ),
              if (!isLast) Divider(color: AppColors.foreground.withValues(alpha: 0.05), height: 1, indent: 70),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAlerts() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
            child: const Icon(Icons.assignment_late_rounded, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SD Pharmacy sub ends in 3 days', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 4),
                Text('Notify the tenant to renew their subscription to prevent service interruption.', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.6), fontSize: 12, height: 1.4)),
                const SizedBox(height: 12),
                Text('SEND REMINDER', style: TextStyle(color: AppColors.warning.withValues(alpha: 1.0), fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 0.5)),
              ],
            ),
          )
        ],
      )
    );
  }

  Widget _buildQuickTenantList() {
    final tenants = [
      {'name': 'ABC Pharmacy', 'status': 'Active', 'color': AppColors.success},
      {'name': 'XYZ Mall', 'status': 'Expired', 'color': AppColors.destructive},
      {'name': 'Metro Grocery', 'status': 'Pending', 'color': AppColors.warning},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: tenants.asMap().entries.map((entry) {
          final index = entry.key;
          final t = entry.value;
          final isLast = index == tenants.length - 1;
          final color = t['color'] as Color;
          
          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                title: Text(t['name'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    (t['status'] as String).toUpperCase(),
                    style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 9, letterSpacing: 0.5),
                  ),
                ),
              ),
              if (!isLast) Divider(color: AppColors.foreground.withValues(alpha: 0.05), height: 1, indent: 20, endIndent: 20),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildQuickActions() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _ActionBtn(icon: Icons.add_home_work_rounded, label: 'Add Tenant', color: AppColors.primary),
          const SizedBox(width: 12),
          _ActionBtn(icon: Icons.card_membership_rounded, label: 'Create Plan', color: AppColors.secondary),
          const SizedBox(width: 12),
          _ActionBtn(icon: Icons.analytics_rounded, label: 'View Reports', color: AppColors.foreground),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final String trend;

  const _StatCard({required this.title, required this.value, required this.icon, required this.color, required this.trend});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.06), blurRadius: 24, offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: color, size: 18),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.arrow_upward_rounded, color: AppColors.success, size: 10),
                    const SizedBox(width: 2),
                    Text(trend, style: const TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value, 
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.foreground, letterSpacing: -0.5)
              ),
              Text(
                title, 
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.foreground.withValues(alpha: 0.5))
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ActionBtn({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: color.withValues(alpha: 0.1),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
