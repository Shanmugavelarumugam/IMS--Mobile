import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../routes/app_routes.dart';

class TenantsScreen extends StatelessWidget {
  const TenantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Manage Tenants', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.w800, fontSize: 18, letterSpacing: -0.5)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: AppColors.foreground),
          onPressed: () => AppRoutes.platformScaffoldKey.currentState?.openDrawer(),
        ),
      ),
      body: Column(
        children: [
          // Top Section: Summary & Actions
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Tenants: 120', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: -0.5)),
                    const SizedBox(height: 2),
                    Text('Active: 95  •  Expired: 25', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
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
          ),

          // Search & Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 4))],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search tenants...',
                        hintStyle: TextStyle(color: AppColors.foreground.withValues(alpha: 0.4), fontSize: 14, fontWeight: FontWeight.w500),
                        prefixIcon: Icon(Icons.search_rounded, color: AppColors.foreground.withValues(alpha: 0.4)),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 52,
                  width: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 4))],
                  ),
                  child: IconButton(icon: const Icon(Icons.tune_rounded, color: AppColors.primary), onPressed: () {}),
                )
              ],
            ),
          ),

          // Tenants List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0).copyWith(bottom: 120),
              physics: const BouncingScrollPhysics(),
              itemCount: 10,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final isActive = index % 3 != 0;
                final type = index % 2 == 0 ? 'Pharmacy' : 'Supermarket';
                final plan = index % 2 == 0 ? 'Pro' : 'Basic';

                return Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.business_rounded, color: AppColors.primary, size: 22),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Tenant ${index + 1}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: -0.5)),
                                const SizedBox(height: 2),
                                Text('tenant${index + 1}.viyon.com', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontSize: 13, fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isActive ? AppColors.success.withValues(alpha: 0.1) : AppColors.destructive.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isActive ? 'ACTIVE' : 'EXPIRED',
                              style: TextStyle(color: isActive ? AppColors.success : AppColors.destructive, fontWeight: FontWeight.w900, fontSize: 10, letterSpacing: 0.5),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.foreground.withValues(alpha: 0.02),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _InfoText(icon: Icons.storefront_rounded, text: type),
                            _InfoText(icon: Icons.card_membership_rounded, text: plan),
                            _InfoText(icon: Icons.calendar_today_rounded, text: '01 Mar 26'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _ActionIconButton(icon: Icons.remove_red_eye_rounded, tooltip: 'View', color: AppColors.foreground),
                          const SizedBox(width: 12),
                          _ActionIconButton(icon: Icons.edit_rounded, tooltip: 'Edit', color: AppColors.secondary),
                          const SizedBox(width: 12),
                          _ActionIconButton(
                            icon: isActive ? Icons.block_rounded : Icons.check_circle_rounded, 
                            tooltip: isActive ? 'Disable' : 'Activate', 
                            color: isActive ? AppColors.destructive : AppColors.success,
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

class _InfoText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoText({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.foreground.withValues(alpha: 0.4)),
        const SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 12, color: AppColors.foreground.withValues(alpha: 0.6), fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;

  const _ActionIconButton({required this.icon, required this.tooltip, required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 6),
            Text(tooltip, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
