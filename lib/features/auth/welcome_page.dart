import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/unsplash_api.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  List<Map<String, dynamic>> photos = [];

  // ✅ EMAIL CONTROLLER (FLOW KE LIYE)
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat(reverse: true);

    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    final data = await UnsplashApi.fetchRandomPhotos(count: 5);
    setState(() {
      photos = List<Map<String, dynamic>>.from(data);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// ✅ FLOW HANDLER
  void _handleContinue(BuildContext context) {
    final email = _emailController.text.trim();

    if (email.isNotEmpty) {
      // 👉 EMAIL ALREADY ENTERED
      context.go('/signup/password');
    } else {
      // 👉 NORMAL FLOW
      context.go('/signup/email');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            /// ───────── TOP IMAGE ZONE ─────────
            SizedBox(
              height: 320,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  if (photos.isNotEmpty) ..._buildPositionedImages(),

                  /// LOGO
                  Positioned(
                    bottom: -50,
                    child: Image.asset(
                      'assets/images/pinterest_logo.png',
                      width: 110,
                      height: 110,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 66),

            /// ───────── TITLE ─────────
            const Text(
              "Create a life\nyou love",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                height: 1.25,
              ),
            ),

            const SizedBox(height: 18),

            /// ───────── EMAIL (OPTIONAL) ─────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                controller: _emailController,
                style: const TextStyle(color: Colors.white),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email address (optional)",
                  hintStyle: const TextStyle(color: Colors.grey),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// ───────── CONTINUE (FLOW ENABLED) ─────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE60023),
                  minimumSize: const Size(double.infinity, 52),
                  shape: const StadiumBorder(),
                ),
                onPressed: () => _handleContinue(context),
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// ───────── GOOGLE ─────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  shape: const StadiumBorder(),
                  side: const BorderSide(color: Colors.grey),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.g_mobiledata,
                        color: Colors.white, size: 34),
                    SizedBox(width: 6),
                    Text(
                      "Continue with Google",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// ───────── FACEBOOK NOTICE ─────────
            const Text(
              "Facebook login is no longer .",
              style: TextStyle(color: Colors.grey, fontSize: 20),
            ),
            const SizedBox(height: 2),
            const Text(
              "available  Recover your account",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                decoration: TextDecoration.underline,
              ),
            ),

            const Spacer(),

            /// ───────── TERMS ─────────
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                "By continuing, you agree to Pinterest's Terms of \n"
                    "Service and acknowledge that you've read our \n"
                    "Privacy Policy. Notice at collection.",
                textAlign: TextAlign.center,
                style:
                TextStyle(color: Colors.grey, fontSize: 14, height: 1.5),
              ),
            ),

            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }

  /// ───────── IMAGE POSITIONS ─────────
  List<Widget> _buildPositionedImages() {
    final positions = [
      const Offset(-160, -80),
      const Offset(160, -90),
      const Offset(0, -150),
      const Offset(-180, 80),
      const Offset(180, 90),
      const Offset(0, 150),
    ];

    final sizes = [110.0, 110.0, 160.0, 110.0, 110.0, 140.0];

    return List.generate(photos.length, (i) {
      final imageUrl = photos[i]['urls']['small'];

      return AnimatedBuilder(
        animation: _controller,
        builder: (_, __) {
          final float =
              sin(_controller.value * pi * 2 + i) * 6;

          return Transform.translate(
            offset: Offset(
              positions[i].dx,
              positions[i].dy + float,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Image.network(
                imageUrl,
                width: sizes[i],
                height: sizes[i],
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      );
    });
  }
}
