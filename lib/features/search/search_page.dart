import 'package:flutter/material.dart';
import '../../../services/unsplash_api.dart';
import '../../../widgets/pin_card.dart';
import 'widgets/hero_slider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  bool _isSearching = false;
  bool _isLoading = false;
  List<dynamic> _photos = [];

  final List<String> _sections = [
    'Cars',
    'Wallpapers',
    'Art',
    'Nature',
    'Technology',
    'Travel',
    'Dark',
  ];

  Future<void> _searchPhotos(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
      _isLoading = true;
    });

    try {
      final res = await UnsplashApi.searchPhotos(query: query, perPage: 30);
      setState(() {
        _photos = res['results'];
      });
    } catch (_) {
      _photos = [];
    }

    setState(() => _isLoading = false);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _isSearching = false;
      _photos.clear();
    });
  }

  void _openCameraPlaceholder() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Visual search coming soon 📷'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: TextField(
              controller: _controller,
              onSubmitted: _searchPhotos,
              decoration: InputDecoration(
                hintText: 'Search for ideas',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_controller.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: _clearSearch,
                      ),
                    IconButton(
                      icon: const Icon(Icons.camera_alt_outlined),
                      onPressed: _openCameraPlaceholder,
                    ),
                  ],
                ),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// 🔄 BODY
          Expanded(
            child: _isSearching
                ? _buildSearchResults()
                : ListView(
              padding: EdgeInsets.zero,
              children: [
                /// 🔝 HERO SLIDER
                const HeroSlider(),
                const SizedBox(height: 12),

                /// 🔽 SECTIONS
                ..._sections.map(
                      (e) => ExploreSection(title: e),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🔎 SEARCH RESULT GRID
  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.7,
      ),
      itemCount: _photos.length,
      itemBuilder: (context, index) {
        return PinCard(photo: _photos[index]);
      },
    );
  }
}

/// 🔥 EXPLORE SECTION (ARROW FIXED)
class ExploreSection extends StatelessWidget {
  final String title;
  const ExploreSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// TITLE + ARROW
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 18),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FullSearchResultPage(query: title),
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        /// HORIZONTAL LIST
        SizedBox(
          height: 190,
          child: FutureBuilder<Map<String, dynamic>>(
            future: UnsplashApi.searchPhotos(query: title, perPage: 10),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final photos = snapshot.data!['results'];

              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: photos.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 130,
                    child: PinCard(photo: photos[index]),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

/// 📄 FULL PAGE RESULT (VERTICAL GRID)
class FullSearchResultPage extends StatelessWidget {
  final String query;
  const FullSearchResultPage({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(query),
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: UnsplashApi.searchPhotos(query: query, perPage: 40),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final photos = snapshot.data!['results'];

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              return PinCard(photo: photos[index]);
            },
          );
        },
      ),
    );
  }
}
