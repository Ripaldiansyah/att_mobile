import 'package:get/get.dart';
import 'package:hyper_ui/core.dart';
import 'package:hyper_ui/service/auth_service/auth_service.dart';

class ProfileController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = "".obs;
  final RxInt counter = 0.obs;

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  Future<void> initializeData() async {
    isLoading.value = true;
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      isLoading.value = false;
      hasError.value = false;
    } catch (e) {
      isLoading.value = false;
      hasError.value = true;
      errorMessage.value = e.toString();
    }
  }

  Future logout() async {
    try {
      await AuthService().logout();
      DBService.clear("token");
      DBService.clear("employee_id");
      DBService.clear("name");
      DBService.clear("XSRF-TOKEN");
      DBService.clear("name");
      DBService.clear("laravel_session");

      Get.offAll(() => LoginView());
    } catch (err) {
      DBService.clear("token");
      DBService.clear("employee_id");
      DBService.clear("name");
      DBService.clear("XSRF-TOKEN");
      DBService.clear("name");
      DBService.clear("laravel_session");

      Get.offAll(() => LoginView());

      if (err is DioException) {
        if (err.response != null && err.response?.data != null) {
          final message = err.response?.data["message"] ?? "Terjadi kesalahan";
          Get.back(result: message);
        } else {
          Get.back(result: "Tidak ada respon server");
        }
      }
    }
  }
}
