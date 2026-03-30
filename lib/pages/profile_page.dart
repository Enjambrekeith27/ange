import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _expanded = false;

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
              'web/assets/profile.png',
              width: screenWidth,
              height: screenHeight * 0.35,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),

          // Hero Animation — image inside CircleAvatar
          Hero(
            tag: 'profile-avatar',
            child: CircleAvatar(
              radius: 50,
              backgroundColor: const Color(0xFFD344FF),
              backgroundImage: const AssetImage(
                'web/assets/profile.png',
              ), // ← image here
              onBackgroundImageError: (_, __) {}, // fallback silently
              child: null, // hides the icon when image loads
            ),
          ),
          const SizedBox(height: 12),

          const Text(
            "Your Profile",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Manage your account details here.",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Animate the properties of Container (implicit animation)
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: _expanded ? screenWidth * 0.85 : screenWidth * 0.5,
              height: _expanded ? 120 : 60,
              decoration: BoxDecoration(
                color: _expanded ? const Color(0xFFD344FF) : Colors.purple[100],
                borderRadius: BorderRadius.circular(_expanded ? 24 : 12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: _expanded ? 16 : 4,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  _expanded ? "Tap to collapse" : "Tap to expand",
                  style: TextStyle(
                    color: _expanded ? Colors.white : Colors.purple[800],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
