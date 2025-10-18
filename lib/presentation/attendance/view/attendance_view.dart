import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class AttendanceView extends StatelessWidget {
  const AttendanceView({
    super.key,
    required this.isCheckin,
  });
  final bool isCheckin;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AttendanceController());

    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.error.value.isNotEmpty) {
        return Scaffold(
          body: Center(child: Text('Error: ${controller.error.value}')),
        );
      }

      return Scaffold(
        appBar: AppBar(
          title: const Text("Dashboard Absensi"),
        ),
        body: Column(
          children: [
            // MAP
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  MobileScanner(
                    controller: controller.controllerQR,
                    onDetect: (barcode) {
                      controller.onQRViewCreated(barcode, isCheckin);
                    },
                  ),
                  Center(
                    child: Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor, width: 3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
