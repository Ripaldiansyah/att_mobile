import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart';

snackbarPrimary({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: primaryColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarSecondary({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: secondaryColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarDanger({required String message, int duration = 4}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: dangerColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarSuccess({required String message, int duration = 4}) {
  Get.snackbar(
    "Sukses",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: successColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarInfo({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: infoColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarWarning({required String message, int duration = 4}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: warningColor,
    colorText: Colors.white,
    duration: Duration(seconds: duration),
  );
}

snackbarSoftPrimary({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: primaryColor.withOpacity(0.2),
    borderColor: primaryColor,
    colorText: primaryColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarSoftSecondary({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: secondaryColor.withOpacity(0.2),
    borderColor: secondaryColor,
    colorText: secondaryColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarSoftDanger({required String message, int duration = 4}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: dangerColor.withOpacity(0.2),
    borderColor: dangerColor,
    colorText: dangerColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarSoftSuccess({required String message, int duration = 4}) {
  Get.snackbar(
    "Sukses",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: successColor.withOpacity(0.2),
    borderColor: successColor,
    colorText: successColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarSoftInfo({required String message, int duration = 4}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: infoColor.withOpacity(0.2),
    borderColor: infoColor,
    colorText: infoColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarSoftWarning({required String message, int duration = 4}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: warningColor.withOpacity(0.2),
    borderColor: warningColor,
    colorText: warningColor,
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftPrimary({
  required String message,
  int duration = 4,
  IconData icon = Icons.task_alt_outlined,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: primaryColor.withOpacity(0.2),
    colorText: primaryColor,
    icon: Icon(icon, color: primaryColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftSecondary({
  required String message,
  int duration = 4,
  IconData icon = Icons.person_pin_circle_outlined,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: secondaryColor.withOpacity(0.2),
    colorText: secondaryColor,
    icon: Icon(icon, color: secondaryColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftSuccess({
  required String message,
  int duration = 4,
  IconData icon = Icons.check_circle_outline,
}) {
  Get.snackbar(
    "Sukses",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: successColor.withOpacity(0.2),
    colorText: successColor,
    icon: Icon(icon, color: successColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftDanger({
  required String message,
  int duration = 4,
  IconData icon = Icons.dangerous_outlined,
}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: dangerColor.withOpacity(0.2),
    colorText: dangerColor,
    icon: Icon(icon, color: dangerColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftInfo({
  required String message,
  int duration = 4,
  IconData icon = Icons.info_outline,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: infoColor.withOpacity(0.2),
    colorText: infoColor,
    icon: Icon(icon, color: infoColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSoftWarning({
  required String message,
  int duration = 4,
  IconData icon = Icons.warning_amber_outlined,
}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: warningColor.withOpacity(0.2),
    colorText: warningColor,
    icon: Icon(icon, color: warningColor),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconPrimary({
  required String message,
  int duration = 4,
  IconData icon = Icons.task_alt_outlined,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: primaryColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSecondary({
  required String message,
  int duration = 4,
  IconData icon = Icons.person_pin_circle_outlined,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: secondaryColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconDanger({
  required String message,
  int duration = 4,
  IconData icon = Icons.dangerous_outlined,
}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: dangerColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconSuccess({
  required String message,
  int duration = 4,
  IconData icon = Icons.check_circle_outline,
}) {
  Get.snackbar(
    "Sukses",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: successColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconInfo({
  required String message,
  int duration = 4,
  IconData icon = Icons.info_outline,
}) {
  Get.snackbar(
    "Info",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: infoColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}

snackbarIconWarning({
  required String message,
  int duration = 4,
  IconData icon = Icons.warning_amber_outlined,
}) {
  Get.snackbar(
    "Warning",
    message,
    snackPosition: SnackPosition.TOP,
    backgroundColor: warningColor,
    colorText: Colors.white,
    icon: Icon(icon, color: Colors.white),
    duration: Duration(seconds: duration),
    borderRadius: 8,
  );
}
