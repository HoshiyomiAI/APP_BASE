import 'package:get/get.dart';

class HomeController extends GetxController {
  // 当前底部导航栏索引
  final currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}
