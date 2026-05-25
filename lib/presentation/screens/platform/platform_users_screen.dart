import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'widgets/platform_screen_template.dart';

class PlatformUsersScreen extends StatelessWidget {
  const PlatformUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Platform Users',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 8,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final isAdmin = index == 0;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.foreground.withValues(alpha: 0.03),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  child: Text(
                    index == 0 ? 'SA' : 'U${index}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        index == 0 ? 'Super Admin' : 'Admin User ${index}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        index == 0
                            ? 'admin@viyon.com'
                            : 'user${index}@viyon.com',
                        style: TextStyle(
                          color: AppColors.foreground.withValues(alpha: 0.5),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (isAdmin ? AppColors.primary : AppColors.secondary)
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isAdmin ? 'SUPERVISOR' : 'ADMIN',
                    style: TextStyle(
                      color: isAdmin ? AppColors.primary : AppColors.secondary,
                      fontWeight: FontWeight.w900,
                      fontSize: 9,
                      letterSpacing: 0.5,
                    ),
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

class RolesPermissionsScreen extends StatelessWidget {
  const RolesPermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Roles & Permissions',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildRoleTile(
              'Super Admin',
              'Full system access, all permissions enabled',
              true,
            ),
            const SizedBox(height: 16),
            _buildRoleTile(
              'Sales Admin',
              'Access to revenue and transactions only',
              false,
            ),
            const SizedBox(height: 16),
            _buildRoleTile(
              'Support Agent',
              'Access to support tools and system logs',
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleTile(String title, String description, bool isLocked) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: -0.5,
                ),
              ),
              if (isLocked)
                const Icon(
                  Icons.lock_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
              color: AppColors.foreground.withValues(alpha: 0.5),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Manage Permissions',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              const Spacer(),
              if (!isLocked)
                IconButton(
                  icon: const Icon(Icons.edit_rounded, size: 18),
                  onPressed: () {},
                ),
            ],
          ),
        ],
      ),
    );
  }
}
