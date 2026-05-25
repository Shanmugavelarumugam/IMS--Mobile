import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../routes/app_routes.dart';
import 'platform_drawer.dart';

class PlatformScreenTemplate extends StatelessWidget {
  final String title;
  final Widget? body;
  final List<Widget>? actions;
  final bool showDrawer;

  const PlatformScreenTemplate({
    super.key,
    required this.title,
    this.body,
    this.actions,
    this.showDrawer = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.foreground,
            fontWeight: FontWeight.w800,
            fontSize: 18,
            letterSpacing: -0.5,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded, color: AppColors.foreground),
            onPressed: () {
              final scaffold = Scaffold.of(context);
              if (scaffold.hasDrawer) {
                scaffold.openDrawer();
              } else {
                // Fallback to root platform drawer if no local drawer exists
                AppRoutes.platformScaffoldKey.currentState?.openDrawer();
              }
            },
          ),
        ),
        actions: actions,
      ),
      drawer: showDrawer ? const PlatformDrawer() : null,
      body: body ?? const Center(
        child: Text('Under Construction', style: TextStyle(color: AppColors.foreground, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
