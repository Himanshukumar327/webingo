import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webingo_infotech_assignment/controller/choose_seat_controller.dart';

class ChooseSeatsScreen extends StatelessWidget {
  const ChooseSeatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SeatController());
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(0, -1),
                end: Alignment(0, 0.6),
                colors: [Color(0xFFCBFF49), Color(0x00CBFF49)],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _DynamicIsland(),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: width * 0.05,
                        backgroundImage: const NetworkImage(
                          "https://images.unsplash.com/photo-1651684215020-f7a5b6610f23?w=500",
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Samantha',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      const Icon(CupertinoIcons.search,
                          size: 30, color: Colors.black),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: EdgeInsets.fromLTRB(18, 8, 18, 0),
                  child: Row(
                    children: [
                      Icon(Icons.arrow_back, size: 30, color: Colors.black),
                      SizedBox(width: 10),
                      Text(
                        'Choose Seats',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final seatSize =
                            constraints.maxWidth < 400 ? 24.0 : 28.0;
                            final gap = constraints.maxWidth < 400 ? 4.0 : 6.0;
                            return Obx(() {
                              // Convert reactive RxSet<Point> to regular Set<Point> so .contains() happens non-reactively inside _SeatMap
                              final selectedSeats = controller.selected.toSet();
                              final reservedSeats = controller.reserved.toSet();

                              return _SeatMap(
                                layout: controller.rowLayout,
                                isReserved: (point) => reservedSeats.contains(point),
                                isSelected: (point) => selectedSeats.contains(point),
                                onTap: controller.toggleSeat,
                                seatSize: seatSize,
                                gap: gap,
                              );
                            });


                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      const _Legend(
                        selectedColor: Color(0xFF9866FF),
                        reservedColor: Colors.black,
                        availableColor: Color(0xFFD8D4CA),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
            Obx(() {
              // Access the reactive 'selected' so that when it changes, this widget rebuilds
              final selectedSeats = controller.selected;
              return _BottomBuyCard(
                seatsLabel: controller.selectedSeatsLabel,
                rowsLabel: controller.selectedRowsLabel,
              );
            })

            ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DynamicIsland extends StatelessWidget {
  const _DynamicIsland();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 42,
      child: Center(
        child: SizedBox(
          width: 160,
          height: 34,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: SizedBox(
                  width: 10,
                  height: 10,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFF0A84FF),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SeatMap extends StatelessWidget {
  final List<int> layout;
  final bool Function(Point) isReserved;
  final bool Function(Point) isSelected;
  final void Function(Point) onTap;
  final double seatSize;
  final double gap;

  const _SeatMap({
    required this.layout,
    required this.isReserved,
    required this.isSelected,
    required this.onTap,
    required this.seatSize,
    required this.gap,
  });

  @override
  Widget build(BuildContext context) {
    const available = Color(0xFFD8D4CA);
    const selected = Color(0xFF9866FF);

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(layout.length, (r) {
          int totalSeats = layout[r];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Row(
                    children: List.generate((totalSeats / 2).floor(), (c) {
                      final p = Point(r, c);
                      final isR = isReserved(p);
                      final isS = isSelected(p);
                      return GestureDetector(
                        onTap: () => onTap(p),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: seatSize,
                          height: seatSize,
                          margin: EdgeInsets.symmetric(horizontal: gap),
                          decoration: BoxDecoration(
                            color: isR
                                ? Colors.black
                                : isS
                                ? selected
                                : available,
                            shape: BoxShape.circle,
                            boxShadow: isS
                                ? [
                              BoxShadow(
                                color: selected.withOpacity(0.35),
                                blurRadius: 10,
                                spreadRadius: 1,
                              )
                            ]
                                : null,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                SizedBox(width: gap * 5),
                Flexible(
                  child: Row(
                    children: List.generate((totalSeats / 2).floor(), (c) {
                      final colIndex = c + (totalSeats / 2).floor();
                      final p = Point(r, colIndex);
                      final isR = isReserved(p);
                      final isS = isSelected(p);
                      return GestureDetector(
                        onTap: () => onTap(p),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: seatSize,
                          height: seatSize,
                          margin: EdgeInsets.symmetric(horizontal: gap),
                          decoration: BoxDecoration(
                            color: isR
                                ? Colors.black
                                : isS
                                ? selected
                                : available,
                            shape: BoxShape.circle,
                            boxShadow: isS
                                ? [
                              BoxShadow(
                                color: selected.withOpacity(0.35),
                                blurRadius: 10,
                                spreadRadius: 1,
                              )
                            ]
                                : null,
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color selectedColor;
  final Color reservedColor;
  final Color availableColor;

  const _Legend({
    required this.selectedColor,
    required this.reservedColor,
    required this.availableColor,
  });

  Widget _dot(Color c) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
  );

  @override
  Widget build(BuildContext context) {
    final style = GoogleFonts.poppins(
        fontSize: 14, color: Color(0xFF222222), fontWeight: FontWeight.w600);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          _dot(selectedColor),
          const SizedBox(width: 8),
          Text('Selected', style: style),
          const Spacer(),
          _dot(reservedColor),
          const SizedBox(width: 8),
          Text('Reserved', style: style),
          const Spacer(),
          _dot(availableColor),
          const SizedBox(width: 8),
          Text('Available', style: style),
        ],
      ),
    );
  }
}

class _BottomBuyCard extends StatelessWidget {
  final String seatsLabel;
  final String rowsLabel;

  const _BottomBuyCard({
    required this.seatsLabel,
    required this.rowsLabel,
  });

  @override
  Widget build(BuildContext context) {
    const lilac = Color(0xFF9866FF);
    final isSmallScreen = MediaQuery.of(context).size.width < 400;

    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(38),
        child: Container(
          color: Colors.black,
          padding: const EdgeInsets.all(22),
          child: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on_rounded,
                        color: Colors.white70, size: 20),
                    SizedBox(width: 8),
                    Text('Cinema Max',
                        style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 18),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _InfoBlock(
                          title: 'Date',
                          value: '08.04',
                          isSmallScreen: isSmallScreen),
                      const SizedBox(width: 14),
                      const _TimePill(value: '21:55', subtitle: 'Hour'),
                      const SizedBox(width: 14),
                      _InfoBlock(
                          title: 'Seats',
                          value: seatsLabel,
                          isSmallScreen: isSmallScreen),
                      const SizedBox(width: 14),
                      _InfoBlock(
                          title: 'Row',
                          value: rowsLabel,
                          isSmallScreen: isSmallScreen),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Price',
                            style: GoogleFonts.poppins(
                                color: Colors.white60,
                                fontSize: isSmallScreen ? 14 : 16)),
                        const SizedBox(height: 4),
                        Text(
                          '\$${22 * seatsLabel.split(',').length}',
                          style: GoogleFonts.poppins(
                              color: lilac,
                              fontWeight: FontWeight.bold,
                              fontSize: isSmallScreen ? 18 : 24),
                        )
                      ],
                    ),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFDFB9FF), Color(0xFFB192FF)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: lilac.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 1)
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.symmetric(
                              vertical: isSmallScreen ? 8 : 12,
                              horizontal: isSmallScreen ? 18 : 28),
                        ),
                        child: Text(
                          'Buy',
                          style: GoogleFonts.poppins(
                              fontSize: isSmallScreen ? 18 : 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final String value;
  final bool isSmallScreen;

  const _InfoBlock({
    required this.title,
    required this.value,
    required this.isSmallScreen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF191927),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              fontSize: isSmallScreen ? 18 : 22,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(title,
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: isSmallScreen ? 14 : 16,
              )),
        ],
      ),
    );
  }
}

class _TimePill extends StatelessWidget {
  final String value;
  final String subtitle;

  const _TimePill({required this.value, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF191927),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white)),
          Text(subtitle,
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white60)),
        ],
      ),
    );
  }
}
