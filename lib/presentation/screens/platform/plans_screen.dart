import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../routes/app_routes.dart';

class PlansScreen extends StatelessWidget {
  const PlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Subscription Plans', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.w800, fontSize: 18, letterSpacing: -0.5)),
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
            // Top Summary Row (Responsive to fix overflow)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Plans: 3', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
                      const SizedBox(height: 2),
                      Text('Top Plan: Pro  •  Rev: ₹1.5M', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('New', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),

            // Plans List
            _buildPlanCard(
              title: 'Basic Plan',
              price: '₹499',
              period: '/ month',
              features: ['100 Products limit', '2 Staff Users', 'Basic Reports'],
              color: AppColors.secondary,
            ),
            const SizedBox(height: 20),
            _buildPlanCard(
              title: 'Pro Plan',
              price: '₹999',
              period: '/ month',
              features: ['1000 Products', 'Unlimited Users', 'Advanced Reports', 'Priority Support'],
              color: AppColors.primary,
              isPopular: true,
            ),
            const SizedBox(height: 20),
            _buildPlanCard(
              title: 'Enterprise',
              price: '₹1999',
              period: '/ month',
              features: ['Unlimited Products', 'Unlimited Users', 'Custom Analytics', 'Dedicated Account Manager'],
              color: AppColors.foreground,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard({required String title, required String price, required String period, required List<String> features, required Color color, bool isPopular = false}) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: isPopular ? color.withValues(alpha: 0.4) : AppColors.foreground.withValues(alpha: 0.05), width: isPopular ? 2 : 1),
        boxShadow: [
          BoxShadow(color: (isPopular ? color : AppColors.foreground).withValues(alpha: 0.04), blurRadius: 24, offset: const Offset(0, 12)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isPopular)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: color, 
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))],
                        ),
                        child: const Text('MOST POPULAR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 9, letterSpacing: 1.5)),
                      ),
                    Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12), 
                decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)), 
                child: Icon(Icons.card_membership_rounded, color: color, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(price, style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: color, letterSpacing: -1.5)),
              const SizedBox(width: 4),
              Text(period, style: TextStyle(fontSize: 14, color: AppColors.foreground.withValues(alpha: 0.5), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          Divider(color: AppColors.foreground.withValues(alpha: 0.05), height: 1),
          const SizedBox(height: 24),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 14.0),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: AppColors.success.withValues(alpha: 0.1), shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded, color: AppColors.success, size: 14),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(f, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.foreground.withValues(alpha: 0.8)))),
              ],
            ),
          )),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text('Edit Plan', style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 14)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.destructive.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.delete_outline_rounded, color: AppColors.destructive, size: 20),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
