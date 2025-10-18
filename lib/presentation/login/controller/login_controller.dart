import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart' hide GetHelper;

String? get token => DBService.get("token");
String? get employeeIdSave => DBService.get("employee_id");
String? get name => DBService.get("name");
String? get role => DBService.get("role");

class LoginController extends GetxController {
  final RxBool hasError = false.obs;
  final RxString errorMessage = "".obs;
  final RxInt counter = 0.obs;
  final RxString employeeId = "".obs;
  final RxString password = "".obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
  }

  Future login() async {
    bool isNotValid = formKey.currentState!.validate() == false;
    showLoading();
    if (isNotValid) {
      hideLoading();
      return;
    }

    try {
      var user = await AuthService().login(
        employeeId: employeeId.value,
        password: password.value,
      );

      hideLoading();
      if (user.data["message"] == "Login successful") {
        DBService.set("token", user.data["data"]["token"]);
        DBService.set("employee_id", user.data["data"]["employee_id"]);
        DBService.set("name", user.data["data"]["name"]);
        DBService.set("role", user.data["data"]["role"]);
        Get.offAll(() => MenuListView());
        return snackbarSuccess(
            message: user.data["message"] ?? "Login Berhasil");
      }

      return snackbarDanger(message: user.data["message"] ?? "Login gagal");
    } catch (err) {
      hideLoading();

      if (err is DioException) {
        if (err.response != null && err.response?.data != null) {
          // Ambil pesan dari server (JSON)
          final message = err.response?.data["message"] ?? "Terjadi kesalahan";
          snackbarDanger(message: message);
        } else {
          // Kalau server tidak ada respon
          snackbarDanger(message: err.message ?? "Tidak ada respon server");
        }
      } else {
        snackbarDanger(message: "Tidak ada respon dari server");
      }
    }
  }
}
