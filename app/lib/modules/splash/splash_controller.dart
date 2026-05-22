import 'package:get/get.dart';
import '../../routes/app_pages.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _initApp();
  }

  Future<void> _initApp() async {
    // 这里可以执行全局初始化逻辑，例如获取远程配置、检查登录状态等
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // 跳转到主页，并清空历史路由
    Get.offAllNamed(Routes.HOME);
  }
}
