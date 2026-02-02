import 'package:flutter/material.dart';
import '../features/pin_detail/pin_detail_page.dart';

class PinCard extends StatelessWidget {
  final Map<String, dynamic> photo;

  const PinCard({
    super.key,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    final String imageUrl = photo['urls']['small'];
    final String photoId = photo['id'];

    return GestureDetector(
      onTap: () {
        debugPrint('PIN CARD TAP ID: $photoId');

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PinDetailPage(
              photo: photo, // 🔥 SAME FULL RESPONSE
            ),
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: Colors.grey.shade900),
              ),
            ),

            Positioned(
              bottom: 6,
              right: 6,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.more_horiz,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
