import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:webingo_infotech_assignment/controller/home_controller.dart';
import 'package:webingo_infotech_assignment/view/screens/widget/home_plan_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.only(bottom: height * 0.17),
            children: [
              SizedBox(height: 10,),
              _buildAppBar(context, controller),
              _buildBanner(height),
              WeekCalendar(
                onDateTap: (date) => controller.changeDate(date),
                selectedDate: controller.selectedDate,
              ),
              Obx(() {
                if (controller.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (controller.errorMessage.isNotEmpty) {
                  return Center(child: Text("Error: ${controller.errorMessage}"));
                }
                if (controller.plans.isEmpty) {
                  return const Center(child: Text("No plans available"));
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.70,
                  ),
                  itemCount: controller.plans.length,
                  itemBuilder: (context, index) {
                    final plan = controller.plans[index];
                    final bool isYellow = index % 2 == 0;

                    return  PlanCard(
                      color: isYellow
                          ? const Color(0xFFF9B548)
                          : const Color(0xFFB7D3FF),
                      label: plan.level,
                      title: plan.title,
                      date: plan.date,
                      time: plan.time,
                      room: plan.room,
                      footer: plan.trainer != null
                          ? TrainerTile(name: plan.trainer.toString())
                          : null,
                    );
                  },
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(width: width * 0.5, child: const SocialCard()),
                  ],
                ),
              ),
            ],
          ),

          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: const BottomPillNav(),
          ),
        ],
      ),
    );
  }

  // 🧱 AppBar section
  Widget _buildAppBar(BuildContext context, HomeController controller) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage("assets/images/profile_image.png"),
          ),
          const SizedBox(width: 12),
          Obx(() {
            final d = controller.selectedDate.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello, Sandra",
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black)),
                Text(
                  "Today ${d.day} ${_monthName(d.month)}.",
                  style: GoogleFonts.poppins(
                      fontSize: 14, fontWeight: FontWeight.w400),
                ),
              ],
            );
          }),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(35),
              border: Border.all(color: Colors.grey.shade300, width: 1),
            ),
            child: const Icon(CupertinoIcons.search),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner(double height) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            "assets/images/home_screen_image.png",
            fit: BoxFit.cover,
            height: height * 0.2,
          ),
        ),
      ),
    );
  }

  static String _monthName(int month) {
    const months = [
      "", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month];
  }
}



class WeekCalendar extends StatelessWidget {
  final Function(DateTime)? onDateTap;
  final Rx<DateTime> selectedDate;

  WeekCalendar({super.key, this.onDateTap, required this.selectedDate});

  final Map<int, bool> dotDays = const {23: true, 25: true, 27: true, 28: true};

  @override
  Widget build(BuildContext context) {
    final List<DateTime> week =
    List.generate(7, (i) => DateTime(2025, 11, 22 + i));

    return Obx(() => Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: week.map((day) {
        bool isSelected = selectedDate.value.day == day.day;
        bool hasDot = dotDays[day.day] ?? false;

        return GestureDetector(
          onTap: () {
            onDateTap?.call(day);
          },
          child: Container(
            width: 52,
            height: 90,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.white,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (hasDot)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor:
                      isSelected ? Colors.white : Colors.black,
                    ),
                  )
                else
                  const SizedBox(height: 8),
                Text(
                  _dayName(day.weekday),
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${day.day}",
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    ));
  }

  String _dayName(int weekday) {
    const names = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
    return names[weekday % 7];
  }
}

class SocialCard extends StatelessWidget {
  const SocialCard({super.key});

  @override
  Widget build(BuildContext context) {
    final icons = [
      Icons.camera_alt_rounded,
      Icons.ondemand_video_rounded,
      Icons.alternate_email_rounded,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5A9FF),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: icons.map((icon) {
          return Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 26, color: Colors.black87),
          );
        }).toList(),
      ),
    );
  }

}



class BottomPillNav extends StatelessWidget {
  const BottomPillNav({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.1,
      decoration: BoxDecoration(
        color: const Color(0xFF0E1220),
        borderRadius: BorderRadius.circular(44),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.015,
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.14,
            height: width * 0.14,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black87, width: 3),
            ),
            child: const Icon(
              CupertinoIcons.house_alt,
              size: 28,
            ),
          ),
          const Spacer(),
          _NavSquare(icon: Icons.grid_view_rounded),
          const Spacer(),
          _NavSquare(icon: Icons.bar_chart_rounded),
          const Spacer(),
          _NavSquare(icon: Icons.person_rounded),
        ],
      ),
    );
  }
}
class _NavSquare extends StatelessWidget {
  final IconData? icon;
  const _NavSquare({this.icon});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: width * 0.1,
      height: width * 0.1,
      decoration: BoxDecoration(
        color: const Color(0xFF141A2B),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        icon ?? Icons.grid_view_rounded,
        color: Colors.white,
        size: width * 0.05,
      ),
    );
  }
}

