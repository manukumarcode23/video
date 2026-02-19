import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/theme_controller.dart';

class Appearance extends StatefulWidget {
  const Appearance({super.key});

  @override
  State<Appearance> createState() => _AppearanceState();
}

class _AppearanceState extends State<Appearance> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildThemeButton(
            'Light',
            themeController.mode == ThemeMode.light,
            () {
              themeController.setMode(ThemeMode.light);
              setState(() {});
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildThemeButton(
            'Dark',
            themeController.mode == ThemeMode.dark,
            () {
              themeController.setMode(ThemeMode.dark);
              setState(() {});
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _buildThemeButton(
            'System',
            themeController.mode == ThemeMode.system,
            () {
              themeController.setMode(ThemeMode.system);
              setState(() {});
            },
          ),
        ),
      ],
    );
  }

  Widget _buildThemeButton(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.grey,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              const Icon(Icons.circle, color: Colors.white, size: 20),
            ],
          ],
        ),
      ),
    );
  }
}
