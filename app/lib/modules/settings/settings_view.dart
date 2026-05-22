import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'settings_controller.dart';
import '../../core/utils/toast_util.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text('settings'.tr, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('account'.tr),
                  _buildCard(
                    children: [
                      ListTile(
                        leading: const Icon(LucideIcons.user),
                        title: Text('profile'.tr),
                        trailing: const Icon(LucideIcons.chevronRight, size: 20),
                        onTap: () {
                          ToastUtil.showInfo('developing'.tr);
                        },
                      ),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(LucideIcons.shield),
                        title: Text('security'.tr),
                        trailing: const Icon(LucideIcons.chevronRight, size: 20),
                        onTap: () {
                          ToastUtil.showInfo('developing'.tr);
                        },
                      ),
                    ],
                  ).animate().fade().slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 24),
                  _buildSectionHeader('appearance'.tr),
                  _buildCard(
                    children: [
                      Obx(() => SwitchListTile(
                        secondary: const Icon(LucideIcons.moon),
                        title: Text('dark_mode'.tr),
                        value: controller.isDarkMode.value,
                        onChanged: controller.toggleTheme,
                      )),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(LucideIcons.globe),
                        title: Text('language'.tr),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Obx(() => Text(controller.currentLanguageText, style: const TextStyle(color: Colors.grey))),
                            const Icon(LucideIcons.chevronRight, size: 20),
                          ],
                        ),
                        onTap: () {
                          _showLanguagePicker(context);
                        },
                      ),
                    ],
                  ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 24),
                  _buildSectionHeader('other'.tr),
                  _buildCard(
                    children: [
                      ListTile(
                        leading: const Icon(LucideIcons.trash2),
                        title: Text('clear_cache'.tr),
                        trailing: Obx(() => Text(
                          controller.cacheSize.value,
                          style: const TextStyle(color: Colors.grey),
                        )),
                        onTap: controller.clearCache,
                      ),
                      const Divider(height: 1, indent: 56),
                      ListTile(
                        leading: const Icon(LucideIcons.info),
                        title: Text('about'.tr),
                        trailing: const Icon(LucideIcons.chevronRight, size: 20),
                        onTap: () {
                          Get.dialog(
                            AlertDialog(
                              title: Text('about'.tr),
                              content: Text('${'app_name'.tr} v1.0.0\n基于 Flutter 和 GetX 构建的基础底座框架。'),
                              actions: [
                                TextButton(
                                  onPressed: () => Get.back(),
                                  child: Text('confirm'.tr),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.errorContainer,
                          foregroundColor: Theme.of(context).colorScheme.onErrorContainer,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          ToastUtil.showInfo('developing'.tr);
                        },
                        child: Text('logout'.tr, style: const TextStyle(fontSize: 16)),
                      ),
                    ),
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1, end: 0),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    Get.bottomSheet(
      Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('简体中文'),
                trailing: Obx(() => controller.currentLanguage.value == 'zh_CN' 
                  ? const Icon(Icons.check, color: Colors.blue) 
                  : const SizedBox.shrink()),
                onTap: () => controller.changeLanguage('zh_CN'),
              ),
              const Divider(height: 1),
              ListTile(
                title: const Text('English'),
                trailing: Obx(() => controller.currentLanguage.value == 'en_US' 
                  ? const Icon(Icons.check, color: Colors.blue) 
                  : const SizedBox.shrink()),
                onTap: () => controller.changeLanguage('en_US'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: children,
      ),
    );
  }
}