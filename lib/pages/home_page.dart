import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<Offset>> _slideAnimations;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    // Staggered Animation — each item slides in with a delay
    _slideAnimations = List.generate(3, (i) {
      final start = i * 0.2;
      return Tween<Offset>(
        begin: const Offset(0, 0.4),
        end: Offset.zero,
      ).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(start, start + 0.5, curve: Curves.easeOut),
        ),
      );
    });

    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // FadeTransition on image
          FadeTransition(
            opacity: _fadeAnim,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Image.asset(
                'web/assets/home.png', // AssetImage equivalent via Image.asset
                width: screenWidth,
                height: screenHeight * 0.4,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Staggered item 1
          SlideTransition(
            position: _slideAnimations[0],
            child: const Text(
              "Welcome Home!",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),

          // Staggered item 2
          SlideTransition(
            position: _slideAnimations[1],
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                "Browse your feed, check messages, and manage your profile.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Staggered item 3
          SlideTransition(
            position: _slideAnimations[2],
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.explore_rounded),
              label: const Text("Explore"),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
