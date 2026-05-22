import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ToastUtil {
  /// 显示成功提示
  static void showSuccess(String message, {String? title}) {
    Get.snackbar(
      title ?? 'tips'.tr,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withOpacity(0.1),
      colorText: Colors.green[800],
      icon: Icon(Icons.check_circle, color: Colors.green[800]),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  /// 显示错误提示
  static void showError(String message, {String? title}) {
    Get.snackbar(
      title ?? 'tips'.tr,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withOpacity(0.1),
      colorText: Colors.red[800],
      icon: Icon(Icons.error, color: Colors.red[800]),
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  /// 显示普通提示
  static void showInfo(String message, {String? title}) {
    Get.snackbar(
      title ?? 'tips'.tr,
      message,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }

  /// 显示加载中（全屏遮罩）
  static void showLoading({String? text}) {
    if (Get.isDialogOpen == true) return;
    Get.dialog(
      Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(Get.context!).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              if (text != null) ...[
                const SizedBox(height: 16),
                Text(text, style: const TextStyle(fontSize: 14)),
              ]
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  /// 隐藏加载中
  static void hideLoading() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
