import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final List<bool> _selected = [false, false, false, false];

  final List<Map<String, dynamic>> _settingsItems = [
    {'icon': Icons.notifications_rounded, 'title': 'Notifications'},
    {'icon': Icons.lock_rounded, 'title': 'Privacy'},
    {'icon': Icons.palette_rounded, 'title': 'Appearance'},
    {'icon': Icons.help_rounded, 'title': 'Help & Support'},
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            child: Image.asset(
              'web/assets/setting.png',
              width: screenWidth,
              height: screenHeight * 0.35,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Settings",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Customize your app preferences.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 16),

          // Implicit animation — AnimatedContainer per tile
          ...List.generate(_settingsItems.length, (index) {
            final isSelected = _selected[index];
            return GestureDetector(
              onTap: () => setState(() => _selected[index] = !_selected[index]),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFD344FF).withOpacity(0.15)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFFD344FF)
                          : Colors.grey.shade300,
                      width: isSelected ? 2 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(
                          isSelected ? 0.08 : 0.03,
                        ),
                        blurRadius: isSelected ? 12 : 4,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _settingsItems[index]['icon'] as IconData,
                        color: isSelected
                            ? const Color(0xFFD344FF)
                            : Colors.grey[600],
                      ),
                      const SizedBox(width: 16),
                      Text(
                        _settingsItems[index]['title'] as String,
                        style: TextStyle(
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isSelected
                              ? const Color(0xFFD344FF)
                              : Colors.black87,
                        ),
                      ),
                      const Spacer(),
                      AnimatedRotation(
                        turns: isSelected ? 0.25 : 0,
                        duration: const Duration(milliseconds: 400),
                        child: const Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
