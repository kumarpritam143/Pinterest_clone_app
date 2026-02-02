import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/saved_pins_provider.dart';
import '../../widgets/pin_card.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() =>
      _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final savedPins = ref.watch(savedPinsProvider);
    final bool showSearch =
        _tabController.index == 0 || _tabController.index == 1;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            /// PROFILE + TABS
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.blue,
                    child: Text("P",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: TabBar(
                        controller: _tabController,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.grey,
                        indicatorColor: Colors.transparent,
                        indicator: const UnderlineTabIndicator(
                          borderSide:
                          BorderSide(width: 2, color: Colors.white),
                          insets:
                          EdgeInsets.symmetric(horizontal: 18),
                        ),
                        tabs: const [
                          Tab(text: "Pins"),
                          Tab(text: "Boards"),
                          Tab(text: "Collages"),
                        ],
                      ),
                    ),
                  ),
                  const Icon(Icons.add, color: Colors.white),
                ],
              ),
            ),

            if (showSearch)
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search your Pins",
                    filled: true,
                    fillColor: Colors.grey.shade900,
                    prefixIcon:
                    const Icon(Icons.search, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  /// PINS TAB
                  savedPins.isEmpty
                      ? const Center(
                      child: Text(
                        "No Pins yet",
                        style:
                        TextStyle(color: Colors.grey),
                      ))
                      : GridView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: savedPins.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.65,
                    ),
                    itemBuilder: (_, index) {
                      return PinCard(
                        photo: savedPins[index],
                      );
                    },
                  ),

                  const Center(
                      child: Text("Boards",
                          style: TextStyle(color: Colors.grey))),
                  const Center(
                      child: Text("Collages",
                          style: TextStyle(color: Colors.grey))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
