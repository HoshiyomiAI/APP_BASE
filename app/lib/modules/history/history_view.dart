import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text('history'.tr, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(LucideIcons.history, size: 64, color: Colors.grey)
                      .animate(onPlay: (controller) => controller.repeat(reverse: true))
                      .moveY(begin: -8, end: 8, duration: 1500.ms, curve: Curves.easeInOut),
                  const SizedBox(height: 16),
                  Text('developing'.tr, style: const TextStyle(color: Colors.grey, fontSize: 16))
                      .animate()
                      .fade(duration: 500.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
