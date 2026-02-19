import 'package:flutter/material.dart';
import 'package:hlsflow/routes/routes.dart';
import 'package:hlsflow/theme/theme_font.dart';

class MenuItems extends StatelessWidget {
  const MenuItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: ThemeFont.text(
            'Other',
            style: ThemeFont.menuText,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 16),
        _buildMenuTile(
          context: context,
          icon: Icons.assessment_outlined,
          title: 'Reports', 
          subtitle: 'View app reports and analytics',
          onTap: ()=> Navigator.pushNamed(context, AppRoutes.reports),
        ),
        const SizedBox(height: 12),
        _buildMenuTile(
          context: context,
          icon: Icons.feedback_outlined,
          title: 'Feedback',
          subtitle: 'Send us your feedback',
          onTap: ()=> Navigator.pushNamed(context, AppRoutes.feedback),
        ),
        const SizedBox(height: 12),
        _buildMenuTile(
          context: context,
          icon: Icons.info_outline,
          title: 'About',
          subtitle: 'App version and information',
          onTap: ()=> Navigator.pushNamed(context, AppRoutes.about),
        ),
        const SizedBox(height: 12),
        _buildMenuTile(
          context: context,
          icon: Icons.help_outline,
          title: 'Help & Support',
          subtitle: 'Get help with the app',
          onTap: ()=> Navigator.pushNamed(context, AppRoutes.help),
        ),
      ],
    );
  }

  Widget _buildMenuTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.blue, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400], size: 24),
          ],
        ),
      ),
    );
  }
}
