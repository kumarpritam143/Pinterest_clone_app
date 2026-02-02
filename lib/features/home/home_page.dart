import 'package:flutter/material.dart';
import '../../services/unsplash_api.dart';
import '../../widgets/pin_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> photos = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    try {
      final List<dynamic> data = await UnsplashApi.fetchPhotos();

      // 🔐 SAFE CAST + FILTER
      final List<Map<String, dynamic>> validPhotos = [];

      for (final item in data) {
        if (item is Map<String, dynamic> &&
            item['id'] != null &&
            item['urls'] != null &&
            item['urls']['small'] != null) {
          validPhotos.add(item);
        }
      }

      setState(() {
        photos = validPhotos;
        loading = false;
      });

      // 🔍 DEBUG: confirm full response
      for (final p in photos) {
        debugPrint('HOME ID: ${p['id']}');
      }
    } catch (e) {
      debugPrint('Unsplash error: $e');
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        physics: const BouncingScrollPhysics(),
        itemCount: photos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.65,
        ),
        itemBuilder: (context, index) {
          final photo = photos[index];

          return PinCard(
            photo: photo, // 🔥 FULL RESPONSE PASS
          );
        },
      ),
    );
  }
}
