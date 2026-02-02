import 'package:flutter/material.dart';

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 12),

            /// 🔝 HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Inbox",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Icon(Icons.edit, color: Colors.white),
              ],
            ),

            const SizedBox(height: 24),

            /// 📩 MESSAGES HEADER
            _sectionHeader("Messages"),

            /// PINTEREST INDIA MESSAGE
            _messageTile(
              avatar: const CircleAvatar(
                backgroundColor: Colors.red,
                child: Icon(Icons.push_pin, color: Colors.white),
              ),
              title: "Pinterest India",
              subtitle: "Sent a Pin",
              trailing: "5y",
              showDot: true,
            ),

            /// FIND PEOPLE
            _messageTile(
              avatar: const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person_add, color: Colors.white),
              ),
              title: "Find people to message",
              subtitle: "Connect to start chatting",
            ),

            const SizedBox(height: 32),

            /// 🔔 UPDATES HEADER
            _sectionHeader("Updates"),

            const SizedBox(height: 40),

            /// EMPTY STATE
            Column(
              children: const [
                CircleAvatar(
                  radius: 70,
                  backgroundColor: Color(0xFF1E3A5F),
                  child: Icon(
                    Icons.local_drink,
                    size: 80,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Updates show activity on your Pins and boards and give you tips on topics to explore. They’ll be here soon.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  /// ================= HELPERS =================

  static Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "See all",
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  static Widget _messageTile({
    required Widget avatar,
    required String title,
    required String subtitle,
    String? trailing,
    bool showDot = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        children: [
          avatar,
          if (showDot)
            const Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                radius: 5,
                backgroundColor: Colors.red,
              ),
            ),
        ],
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Colors.grey),
      ),
      trailing: trailing != null
          ? Text(
        trailing,
        style: const TextStyle(color: Colors.grey),
      )
          : null,
      onTap: () {
        // 🔜 Future: open chat screen
      },
    );
  }
}
