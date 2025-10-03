import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webingo_infotech_assignment/controller/home_controller.dart';

class YourPlanScreen extends StatelessWidget {
  final DateTime date;
  const YourPlanScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.changeDate(date);
    });

    return Obx(() {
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

          return PlanCard(
            color: isYellow ? const Color(0xFFF9B548) : const Color(0xFFB7D3FF),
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
    });
  }
}

class PlanCard extends StatelessWidget {
  const PlanCard({
    super.key,
    required this.color,
    required this.label,
    required this.title,
    required this.date,
    required this.time,
    required this.room,
    this.headerRight,
    this.footer,
  });

  final Color color;
  final String label;
  final String title;
  final String date;
  final String time;
  final String room;
  final Widget? headerRight;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.45),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: Text(label,
                      style: Theme.of(context).textTheme.bodyMedium),
                ),
              ),
              const Spacer(),
              if (headerRight != null) headerRight!,
            ],
          ),
          const SizedBox(height: 14),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(date, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          Text(time, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          Text(room, style: Theme.of(context).textTheme.bodyMedium),
          if (footer != null) ...[
            const SizedBox(height: 18),
            const Divider(height: 1, thickness: 1, color: Colors.black12),
            const SizedBox(height: 12),
            footer!,
          ],
        ],
      ),
    );
  }
}


class TrainerTile extends StatelessWidget {
  const TrainerTile({super.key, required this.name, this.imageUrl});
  final String name;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundImage: imageUrl != null ? NetworkImage(imageUrl!) : null,
          child: imageUrl == null
              ? const Text('T', style: TextStyle(fontWeight: FontWeight.w700))
              : null,
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Trainer',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: Colors.black87)),
            Text(name, style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}