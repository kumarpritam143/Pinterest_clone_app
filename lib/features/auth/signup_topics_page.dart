import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../services/unsplash_api.dart';
import '../../services/auth_storage.dart';


class SignupTopicsPage extends StatefulWidget {
  const SignupTopicsPage({super.key});

  @override
  State<SignupTopicsPage> createState() => _SignupTopicsPageState();
}

class _SignupTopicsPageState extends State<SignupTopicsPage> {
  final List<String> topics = [
    "Drawings",
    "Memes",
    "Interior Design",
    "Anime",
    "Photography",
    "Design",
    "Art",
    "Astronomy",
    "Animals",
    "Tattoos",
    "Food and Drink",
    "Wallpapers",
    "Fitness",
    "Vehicles",
    "Quotes",
  ];

  final Map<String, String> topicImages = {};
  final Set<String> selectedTopics = {};

  @override
  void initState() {
    super.initState();
    _loadTopicImages();
  }

  Future<void> _loadTopicImages() async {
    for (final topic in topics) {
      try {
        final res = await UnsplashApi.searchPhotos(
          query: topic,
          perPage: 1,
        );

        final results = res['results'] as List;
        if (results.isNotEmpty) {
          topicImages[topic] = results.first['urls']['small'];
        }
      } catch (_) {}
      setState(() {});
    }
  }

  void _toggleTopic(String topic) {
    setState(() {
      if (selectedTopics.contains(topic)) {
        selectedTopics.remove(topic);
      } else {
        selectedTopics.add(topic);
      }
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

        /// 🔙 BACK
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            context.go('/signup/country');
          },
        ),

        /// 🔴 NEXT (ALWAYS ENABLED)
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE60023),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
                padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              ),
              onPressed: () async {
                await AuthStorage.setLoggedIn(true);
                context.go('/app');
              },

              child: const Text(
                "Next",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Welcome to Pinterest",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 6),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Pick 5 or more topics",
              style: TextStyle(color: Colors.grey, fontSize: 19),
            ),
          ),

          const SizedBox(height: 16),

          /// ───────── TOPICS GRID ─────────
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemCount: topics.length,
              itemBuilder: (context, index) {
                final topic = topics[index];
                final imageUrl = topicImages[topic];
                final isSelected = selectedTopics.contains(topic);

                return GestureDetector(
                  onTap: () => _toggleTopic(topic),
                  child: Stack(
                    children: [
                      /// IMAGE (SQUARE BOX)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade900,
                          image: imageUrl != null
                              ? DecorationImage(
                            image: NetworkImage(imageUrl),
                            fit: BoxFit.cover,
                          )
                              : null,
                        ),
                      ),

                      /// OVERLAY
                      Container(
                        color: Colors.black.withOpacity(
                          isSelected ? 0.45 : 0.25,
                        ),
                      ),

                      /// TOPIC NAME
                      Positioned(
                        bottom: 8,
                        left: 8,
                        right: 8,
                        child: Text(
                          topic,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),

                      /// CHECK ICON
                      if (isSelected)
                        const Positioned(
                          top: 6,
                          right: 6,
                          child: Icon(
                            Icons.check_circle,
                            color: Color(0xFFE60023),
                            size: 22,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
