import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
String _displayName = "there"; // demo name

class SignupAgePage extends StatefulWidget {
  const SignupAgePage({super.key});

  @override
  State<SignupAgePage> createState() => _SignupAgePageState();
}

class _SignupAgePageState extends State<SignupAgePage> {
  final TextEditingController _ageController = TextEditingController();
  bool isAgeValid = false;

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _validateAge(String value) {
    final age = int.tryParse(value);
    setState(() {
      isAgeValid = age != null && age >= 13;
    });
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
            context.go('/signup/password');
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ───────── HI (NO NAME) ─────────
            Row(
              children: [
                const Text(
                  "Hi ",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.white,
                  ),
                ),

                /// Editable name
                GestureDetector(
                  onTap: () async {
                    final controller = TextEditingController(text: "there");

                    final result = await showDialog<String>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          backgroundColor: Colors.black,
                          title: const Text(
                            "Edit name",
                            style: TextStyle(color: Colors.white),
                          ),
                          content: TextField(
                            controller: controller,
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              hintText: "Your name",
                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                "Cancel",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(context, controller.text),
                              child: const Text(
                                "Save",
                                style: TextStyle(color: Color(0xFFE60023)),
                              ),
                            ),
                          ],
                        );
                      },
                    );

                    if (result != null && result.isNotEmpty) {
                      setState(() {
                        _displayName = result;
                      });
                    }
                  },
                  child: Row(
                    children: [
                      Text(
                        _displayName,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.edit,
                        size: 14,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
              ],
            ),


            const SizedBox(height: 6),

            /// ───────── TITLE ─────────
            const Text(
              "How old are you?",
              style: TextStyle(
                fontSize: 32,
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

            const SizedBox(height: 24),

            /// ───────── AGE FIELD ─────────
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Age",
                hintStyle: const TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white),
                ),
              ),
              onChanged: _validateAge,
            ),

            const Spacer(),

            /// ───────── NEXT BUTTON ─────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE60023),
                  disabledBackgroundColor:
                  const Color(0xFFE60023).withOpacity(0.4),
                  minimumSize: const Size(double.infinity, 52),
                  shape: const StadiumBorder(),
                ),
                onPressed: isAgeValid
                    ? () {
                  context.go('/signup/gender');
                }
                    : null,
                child: const Text(
                  "Next",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
