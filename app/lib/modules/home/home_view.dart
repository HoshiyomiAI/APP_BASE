import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'home_controller.dart';
import '../history/history_view.dart';
import '../settings/settings_view.dart';
import 'home_dashboard_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // 页面列表，对应底部导航
    final List<Widget> pages = [
      const HomeDashboardView(),
      const HistoryView(),
      const SettingsView(),
    ];

    return Scaffold(
      body: Obx(() => AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.05),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(controller.currentIndex.value),
          child: pages[controller.currentIndex.value],
        ),
      )),
      bottomNavigationBar: Obx(() => NavigationBar(
        selectedIndex: controller.currentIndex.value,
        onDestinationSelected: controller.changePage,
        destinations: [
          NavigationDestination(
            icon: const Icon(LucideIcons.layoutDashboard),
            label: 'home'.tr,
          ),
          NavigationDestination(
            icon: const Icon(LucideIcons.history),
            label: 'history'.tr,
          ),
          NavigationDestination(
            icon: const Icon(LucideIcons.settings),
            label: 'settings'.tr,
          ),
        ],
      )),
    );
  }
}
