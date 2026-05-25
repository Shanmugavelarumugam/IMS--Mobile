import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../routes/app_routes.dart';

class RevenueScreen extends StatelessWidget {
  const RevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Revenue & Transactions', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.w800, fontSize: 18, letterSpacing: -0.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: AppColors.foreground),
          onPressed: () => AppRoutes.platformScaffoldKey.currentState?.openDrawer(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0).copyWith(bottom: 120),
        child: Column(
          children: [
            // Summary Cards Wrapper
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildSummaryCard('Total Revenue', '₹10,50,000', Icons.account_balance_wallet_rounded, AppColors.primary),
                  const SizedBox(width: 16),
                  _buildSummaryCard('This Month', '₹2,50,000', Icons.calendar_month_rounded, AppColors.secondary),
                  const SizedBox(width: 16),
                  _buildSummaryCard('Today', '₹12,000', Icons.today_rounded, AppColors.success),
                  const SizedBox(width: 16),
                  _buildSummaryCard('Pending', '₹25,000', Icons.pending_actions_rounded, AppColors.warning),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Sleek Line Chart
            Container(
              height: 320,
              padding: const EdgeInsets.only(top: 24, bottom: 20, left: 16, right: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.04), blurRadius: 24, offset: const Offset(0, 12))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Revenue Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          children: [
                            Text('This Week', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.foreground.withValues(alpha: 0.8))),
                            const SizedBox(width: 4),
                            Icon(Icons.keyboard_arrow_down_rounded, size: 16, color: AppColors.foreground.withValues(alpha: 0.6)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 32),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true, 
                          drawVerticalLine: false, 
                          getDrawingHorizontalLine: (v) => FlLine(color: AppColors.foreground.withValues(alpha: 0.05), strokeWidth: 1, dashArray: [4, 4])
                        ),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 42,
                              getTitlesWidget: (value, meta) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Text('${value.toInt()}', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 11, fontWeight: FontWeight.bold), textAlign: TextAlign.right),
                              ),
                            )
                          ),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30, // Extra padding below the text to stop cropping
                              getTitlesWidget: (value, meta) {
                                const days = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
                                if (value.toInt() >= 0 && value.toInt() < days.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 10.0), 
                                    child: Text(days[value.toInt()], style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 11, fontWeight: FontWeight.bold))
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
                            spots: const [FlSpot(0, 50), FlSpot(1, 80), FlSpot(2, 60), FlSpot(3, 110), FlSpot(4, 90), FlSpot(5, 130), FlSpot(6, 160)],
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
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Transactions Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 4))]),
                      child: IconButton(icon: const Icon(Icons.filter_list_rounded, size: 20), onPressed: () {}),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 4))]),
                      child: IconButton(icon: const Icon(Icons.download_rounded, size: 20), onPressed: () {}),
                    ),
                  ],
                )
              ],
            ),
            const SizedBox(height: 16),

            // Unified Sleek Transactions List
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: Column(
                children: List.generate(8, (index) {
                  final isSuccess = index != 2 && index != 5;
                  final isLast = index == 7;
                  return Column(
                    children: [
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        leading: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: isSuccess ? AppColors.success.withValues(alpha: 0.1) : AppColors.destructive.withValues(alpha: 0.1), shape: BoxShape.circle),
                          child: Icon(isSuccess ? Icons.check_rounded : Icons.close_rounded, color: isSuccess ? AppColors.success : AppColors.destructive, size: 20),
                        ),
                        title: Text('Tenant Name ${index + 1}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Text('0${index + 1} Mar 26 • ${index % 2 == 0 ? 'Pro' : 'Basic'} Plan', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('₹999', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, letterSpacing: -0.5)),
                            const SizedBox(height: 4),
                            Text(isSuccess ? 'SUCCESS' : 'FAILED', style: TextStyle(color: isSuccess ? AppColors.success : AppColors.destructive, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1.0)),
                          ],
                        ),
                        onTap: () {},
                      ),
                      if (!isLast) Divider(color: AppColors.foreground.withValues(alpha: 0.05), height: 1, indent: 70),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color color) {
    return Container(
      width: 175,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.05), blurRadius: 24, offset: const Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 20),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(value, style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: color, letterSpacing: -1.0)),
          ),
          const SizedBox(height: 2),
          Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.foreground.withValues(alpha: 0.5))),
        ],
      ),
    );
  }
}
