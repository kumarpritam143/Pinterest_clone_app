import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupCountryPage extends StatefulWidget {
  const SignupCountryPage({super.key});

  @override
  State<SignupCountryPage> createState() => _SignupCountryPageState();
}

class _SignupCountryPageState extends State<SignupCountryPage> {
  String selectedCountry = "United States"; // default

  final List<String> countries = [
    "India",
    "United States",
    "United Kingdom",
    "Canada",
    "Australia",
    "Germany",
    "France",
    "Japan",
    "China",
    "Brazil",
    "South Africa",
    "Italy",
    "Spain",
    "Netherlands",
    "Singapore",
    "UAE",
    "Saudi Arabia",
    "New Zealand",
    "Sweden",
    "Norway",
  ];

  void _openCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: countries.map((country) {
            final isSelected = country == selectedCountry;
            return ListTile(
              title: Text(
                country,
                style: const TextStyle(color: Colors.white),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check,
                  color: Color(0xFFE60023))
                  : null,
              onTap: () {
                setState(() {
                  selectedCountry = country;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// ───────── APP BAR ─────────
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            context.go('/signup/gender');
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            /// ───────── TITLE ─────────
            const Text(
              "Pick your country",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 8),

            /// ───────── SUBTITLE ─────────
            const Text(
              "This helps us find you more relevant content.\n"
                  "We won't show it on your profile.",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 32),

            /// ───────── SELECT COUNTRY ROW ─────────
            GestureDetector(
              onTap: _openCountryPicker,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 16),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade800),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedCountry,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: Colors.grey,
                      size: 28,
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            /// ───────── NEXT BUTTON ─────────
            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE60023),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () {
                    context.go('/signup/topics');
                  },
                  child: const Text(
                    "Next",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
