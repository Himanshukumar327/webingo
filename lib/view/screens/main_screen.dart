import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webingo_infotech_assignment/controller/main_screen_controller.dart';
import 'package:webingo_infotech_assignment/view/screens/mandatory_screen/mandatory_screen.dart';
import 'package:webingo_infotech_assignment/view/screens/choose_seat_screen/choose_seat_screen.dart';
import 'package:webingo_infotech_assignment/view/screens/home_screen/home_screen.dart';
import 'message_screen/message_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final MainScreenController controller = Get.put(MainScreenController()); // ✅ Initialize controller

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(5),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: const [
                BoxShadow(
                  color: Colors.white54,
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Stack(
              children: [
                // 🔁 Observe changes
                Obx(() => IndexedStack(
                  index: controller.currentIndex.value,
                  children: [
                    MandatoryScreen(),
                    const SizedBox(), // Placeholder, since index 1 opens HomeScreen
                    const SizedBox(), // Placeholder for Bookings
                    const SizedBox(), // Placeholder for Messages
                  ],
                )),

                // 🔹 Fixed Bottom Navigation
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 8,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Obx(() => BottomNavigationBar(
                            backgroundColor: Colors.transparent,
                            selectedItemColor: Colors.white,
                            unselectedItemColor: Colors.white70,
                            type: BottomNavigationBarType.fixed,
                            currentIndex: controller.currentIndex.value,
                            onTap: (index) {
                              if (index == 0) {
                                controller.changeIndex(index);
                              } else if (index == 1) {
                                Get.to(() => const HomeScreen());
                              } else if (index == 2) {
                                Get.to(() => ChooseSeatsScreen());
                              } else if(index == 3){
                                Get.to(()=> UnderConstructionScreen());
                              }
                            },
                            items: const [
                              BottomNavigationBarItem(
                                  icon: Icon(Icons.explore),
                                  label: "Discover"),
                              BottomNavigationBarItem(
                                  icon: Icon(Icons.favorite),
                                  label: "Favorites"),
                              BottomNavigationBarItem(
                                  icon: Icon(Icons.book),
                                  label: "Bookings"),
                              BottomNavigationBarItem(
                                  icon: Icon(Icons.message),
                                  label: "Messages"),
                            ],
                          )),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 3,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

