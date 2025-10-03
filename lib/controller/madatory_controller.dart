import 'package:get/get.dart';

class MandatoryController extends GetxController {
  RxString location = "Oslo, Norway".obs;
  RxList<bool> isFavoriteList = List<bool>.generate(5, (index) => false).obs;

  void toggleFavorite(int index) {
    isFavoriteList[index] = !isFavoriteList[index];
  }
}
