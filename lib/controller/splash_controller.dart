import 'package:get/get.dart';
import 'package:webingo_infotech_assignment/view/screens/main_screen.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToMainScreen();
  }

  void _navigateToMainScreen() async {
    await Future.delayed(Duration(seconds: 3));
    Get.off(() => MainScreen());
  }
}
