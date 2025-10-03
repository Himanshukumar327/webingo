import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webingo_infotech_assignment/controller/madatory_controller.dart';

class MandatoryScreen extends StatelessWidget {
  MandatoryScreen({super.key});

  final MandatoryController controller = Get.put(MandatoryController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // 🔹 Top Section (Hero Image)
          _buildTopHero(),

          // 🔹 Scrollable Content
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const SizedBox(height: 25),

                _sectionTitle("The most relevant"),
                const SizedBox(height: 15),

                _horizontalFavoriteList(width),

                const SizedBox(height: 25),

                _sectionTitle("Discover new places"),
                const SizedBox(height: 15),

                _horizontalDiscoverList(),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Top Hero Section
  Widget _buildTopHero() {
    return SizedBox(
      height: 300,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
            child: Image.network(
              "https://picsum.photos/500/300?random=2",
              fit: BoxFit.cover,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Obx(() => Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: Colors.white),
                        const SizedBox(width: 5),
                        Text(
                          controller.location.value,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    )),
                    const CircleAvatar(
                      radius: 16,
                      backgroundImage:
                      NetworkImage("https://i.pravatar.cc/150?img=3"),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  "Hey, Martin! Tell us where you want to go",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.white),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Search places",
                              style: GoogleFonts.poppins(
                                  fontSize: 16, color: Colors.white)),
                          const SizedBox(height: 4),
                          Text("Date range · Number of guests",
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: Colors.white70)),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔸 Section Title Widget
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(title,
          style: GoogleFonts.poppins(
              fontSize: 18, fontWeight: FontWeight.w600)),
    );
  }

  // 🔸 Horizontal Favorite List
  Widget _horizontalFavoriteList(double width) {
    return SizedBox(
      height: 380,
      width: double.infinity,
      child: Obx(() => ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.isFavoriteList.length,
        itemBuilder: (context, index) {
          final isFavorite = controller.isFavoriteList[index];
          return Container(
            width: width * 0.9,
            margin: const EdgeInsets.all(8),
            child: Card(
              color: Colors.white,
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Image & Favorite Icon
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Image.network(
                            "https://picsum.photos/500/300?random=${index + 1}",
                            width: double.infinity,
                            height: 220,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            right: 15,
                            top: 15,
                            child: GestureDetector(
                              onTap: () => controller.toggleFavorite(index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                padding: const EdgeInsets.all(8),
                                child: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text("Tiny home in Rælingen $index",
                        style: GoogleFonts.poppins(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            size: 18, color: Colors.black),
                        const SizedBox(width: 5),
                        Text("4.96 (217)",
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w400)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text("4 guests · 2 bedrooms · 2 beds · 1 bathroom",
                        style: GoogleFonts.poppins(
                            fontSize: 13, color: Colors.black54)),
                    const SizedBox(height: 5),
                    Text("€117  €91 night · €273 total",
                        style: GoogleFonts.poppins(
                            fontSize: 13, color: Colors.black87)),
                  ],
                ),
              ),
            ),
          );
        },
      )),
    );
  }

  // 🔸 Horizontal Discover List
  Widget _horizontalDiscoverList() {
    return SizedBox(
      height: 120,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        scrollDirection: Axis.horizontal,
        children: [
          _discoverCard("https://picsum.photos/200/120?random=10"),
          _discoverCard("https://picsum.photos/200/120?random=11"),
          _discoverCard("https://picsum.photos/200/120?random=12"),
          _discoverCard("https://picsum.photos/200/120?random=13"),
        ],
      ),
    );
  }

  // 🔸 Discover Image Card
  Widget _discoverCard(String image) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      width: 180,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
      ),
    );
  }
}
