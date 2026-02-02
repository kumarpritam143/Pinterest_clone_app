import 'dart:async';
import 'package:flutter/material.dart';
import '../../../services/unsplash_api.dart';

class HeroSlider extends StatefulWidget {
  const HeroSlider({super.key});

  @override
  State<HeroSlider> createState() => _HeroSliderState();
}

class _HeroSliderState extends State<HeroSlider> {
  final PageController _controller = PageController();
  final List<dynamic> _photos = [];
  int _current = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final res = await UnsplashApi.searchPhotos(
      query: "home decor aesthetic",
      perPage: 6,
    );

    setState(() {
      _photos.addAll(res['results']);
    });

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_photos.isEmpty) return;
      _current = (_current + 1) % _photos.length;
      _controller.animateToPage(
        _current,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_photos.isEmpty) {
      return const SizedBox(
        height: 240,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 250,
          child: PageView.builder(
            controller: _controller,
            itemCount: _photos.length,
            onPageChanged: (i) => setState(() => _current = i),
            itemBuilder: (context, index) {
              final photo = _photos[index];

              return Stack(
                fit: StackFit.expand,
                children: [
                  /// IMAGE
                  Image.network(
                    photo['urls']['regular'],
                    fit: BoxFit.cover,
                  ),

                  /// DARK GRADIENT OVERLAY (Pinterest-like)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.45),
                        ],
                      ),
                    ),
                  ),

                  /// TEXT CONTENT
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 22,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Balanced living",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _beautifyTitle(
                            photo['alt_description'],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),

        /// DOT INDICATOR
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _photos.length,
                (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _current == i ? 8 : 6,
              height: 6,
              decoration: BoxDecoration(
                color:
                _current == i ? Colors.white : Colors.white38,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// CLEAN TITLE (fallback if null)
  String _beautifyTitle(String? text) {
    if (text == null || text.isEmpty) {
      return "Feng Shui tips for a healthy home";
    }

    return text[0].toUpperCase() + text.substring(1);
  }
}
