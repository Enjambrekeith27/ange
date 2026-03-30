import 'package:flutter/material.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  bool _showMessages = false;

  final List<String> _messages = [
    "Hey! How are you?",
    "Flutter is amazing 🚀",
    "Let's build something great!",
    "Animation makes UX better ✨",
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
              'web/assets/message.png',
              width: screenWidth,
              height: screenHeight * 0.35,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            "Messages",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          ElevatedButton.icon(
            onPressed: () => setState(() => _showMessages = !_showMessages),
            icon: Icon(_showMessages ? Icons.visibility_off : Icons.visibility),
            label: Text(_showMessages ? "Hide Messages" : "Show Messages"),
          ),
          const SizedBox(height: 16),

          // Fade widget in and out
          AnimatedOpacity(
            opacity: _showMessages ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 600),
            child: Column(
              children: _messages
                  .map(
                    (msg) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.message_rounded,
                            color: Color(0xFFD344FF),
                          ),
                          title: Text(msg),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
