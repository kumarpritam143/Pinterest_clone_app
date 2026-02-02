import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/unsplash_api.dart';
import '../../providers/saved_pins_provider.dart';

class PinDetailPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> photo;

  const PinDetailPage({super.key, required this.photo});

  @override
  ConsumerState<PinDetailPage> createState() => _PinDetailPageState();
}

class _PinDetailPageState extends ConsumerState<PinDetailPage> {
  bool _showSavedBanner = false;

  @override
  Widget build(BuildContext context) {
    final photo = widget.photo;

    final savedPins = ref.watch(savedPinsProvider);
    final notifier = ref.read(savedPinsProvider.notifier);

    final bool isSaved =
    savedPins.any((p) => p['id'] == photo['id']);

    final imageUrl = photo['urls']?['regular'] ?? '';
    final likes = photo['likes'] ?? 0;

    final user = photo['user'] ?? {};
    final username = user['username'] ?? 'unknown';
    final name = user['name'] ?? '';
    final profileImage = user['profile_image']?['small'];

    final description =
        photo['description'] ?? photo['alt_description'] ?? '';

    final exploreQuery =
    description.isNotEmpty ? description : username;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            /// ================= MAIN CONTENT =================
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE + BACK
                  Stack(
                    children: [
                      Image.network(
                        imageUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 12,
                        left: 12,
                        child: _circleIcon(
                          Icons.arrow_back,
                              () => Navigator.pop(context),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  /// ACTION ROW
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        _iconWithCount(
                            Icons.favorite_border, likes),
                        const SizedBox(width: 14),
                        _iconWithCount(
                            Icons.chat_bubble_outline, 0),
                        const SizedBox(width: 14),

                        IconButton(
                          icon: const Icon(Icons.share,
                              color: Colors.white),
                          onPressed: () {},
                        ),

                        /// THREE DOT MENU
                        IconButton(
                          icon: const Icon(Icons.more_horiz,
                              color: Colors.white),
                          onPressed: () =>
                              _showMoreOptions(context, username),
                        ),

                        const Spacer(),

                        /// SAVE / PROFILE BUTTON
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            isSaved ? Colors.white : Colors.red,
                            foregroundColor:
                            isSaved ? Colors.black : Colors.white,
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () {
                            if (isSaved) {
                              /// 👉 GO TO PROFILE PAGE
                              Navigator.pushNamed(
                                  context, '/profile');
                              return;
                            }

                            notifier.toggle(photo);

                            setState(() {
                              _showSavedBanner = true;
                            });

                            Future.delayed(
                                const Duration(seconds: 2), () {
                              if (mounted) {
                                setState(() {
                                  _showSavedBanner = false;
                                });
                              }
                            });
                          },
                          child: Text(isSaved ? "Profile" : "Save"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// USER INFO
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundImage: profileImage != null
                              ? NetworkImage(profileImage)
                              : null,
                          backgroundColor:
                          Colors.grey.shade800,
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              username,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (name.isNotEmpty)
                              Text(
                                name,
                                style: const TextStyle(
                                    color: Colors.grey),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  if (description.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12),
                      child: Text(
                        description,
                        style:
                        const TextStyle(color: Colors.white),
                      ),
                    ),

                  const SizedBox(height: 24),

                  const _SectionTitle("More to explore"),
                  _RelatedPhotos(query: exploreQuery),
                ],
              ),
            ),

            /// ================= SAVED BANNER =================
            if (_showSavedBanner)
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: profileImage != null
                            ? NetworkImage(profileImage)
                            : null,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          "Saved to Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black, // ✅ BLACK TEXT
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: const StadiumBorder(),
                        ),
                        onPressed: () {},
                        child: const Text("Organize"),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// ================= HELPERS =================

  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.7),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }

  Widget _iconWithCount(IconData icon, int count) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        const SizedBox(width: 4),
        Text(
          count.toString(),
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  /// ================= BOTTOM SHEET =================
  void _showMoreOptions(BuildContext context, String username) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius:
        BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _optionTile("Follow $username"),
              _optionTile("Share this Pin"),
              _optionTile("Copy link"),
              _optionTile("Download image"),
              _optionTile("Hide Pin"),
              _optionTile("Report Pin", destructive: true),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  Widget _optionTile(String text,
      {bool destructive = false}) {
    return ListTile(
      title: Text(
        text,
        style: TextStyle(
          color:
          destructive ? Colors.redAccent : Colors.white,
          fontSize: 16,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}

/// ================= SECTION TITLE =================
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// ================= RELATED PHOTOS =================
class _RelatedPhotos extends StatelessWidget {
  final String query;
  const _RelatedPhotos({required this.query});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: UnsplashApi.searchPhotos(query: query, perPage: 20),
      builder: (_, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: CircularProgressIndicator(),
          );
        }

        final results = snapshot.data!['results'];

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(8),
          itemCount: results.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (_, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                results[index]['urls']['small'],
                fit: BoxFit.cover,
              ),
            );
          },
        );
      },
    );
  }
}
