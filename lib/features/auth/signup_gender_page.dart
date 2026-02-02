import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupGenderPage extends StatefulWidget {
  const SignupGenderPage({super.key});

  @override
  State<SignupGenderPage> createState() => _SignupGenderPageState();
}

class _SignupGenderPageState extends State<SignupGenderPage> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      /// ───────── APP BAR WITH BACK ─────────
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            context.go('/signup/age');
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ───────── TITLE ─────────
            const Text(
              "What's your gender?",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 24),

            /// ───────── OPTIONS ─────────
            _GenderTile(
              title: "Female",
              isSelected: selectedGender == "Female",
              onTap: () {
                setState(() {
                  selectedGender = "Female";
                });
              },
            ),
            _GenderTile(
              title: "Male",
              isSelected: selectedGender == "Male",
              onTap: () {
                setState(() {
                  selectedGender = "Male";
                });
              },
            ),
            _GenderTile(
              title: "Specify another",
              isSelected: selectedGender == "Specify another",
              onTap: () {
                setState(() {
                  selectedGender = "Specify another";
                });
              },
            ),

            const Spacer(),

            /// ───────── NEXT BUTTON ─────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedGender == null
                      ? Colors.grey
                      : const Color(0xFFE60023),
                  minimumSize: const Size(double.infinity, 52),
                  shape: const StadiumBorder(),
                ),
                onPressed: selectedGender == null
                    ? null
                    : () {
                  context.go('/signup/country');
                },
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ───────── GENDER TILE ─────────
class _GenderTile extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderTile({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFFE60023) : Colors.grey,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color:
              isSelected ? const Color(0xFFE60023) : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
