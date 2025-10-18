import 'package:get/get.dart';

class MenuListController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = "".obs;
  final RxInt counter = 0.obs;
  final RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
  }
}
