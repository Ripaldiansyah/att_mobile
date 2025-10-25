import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core.dart';

class ReportAttendancesController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = "".obs;
  final RxList<Map<String, dynamic>> histories = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> filteredHistories =
      <Map<String, dynamic>>[].obs;
  final selectedStatus = "Semua".obs;
  @override
  void onInit() {
    super.onInit();
    loadHistory();
    // initializeData();
  }

  void filterData(String status) {
    selectedStatus.value = status;
    if (status == "Semua") {
      filteredHistories.assignAll(histories);
    } else {
      filteredHistories.assignAll(
          histories.where((item) => item["status"] == status).toList());
    }

    // print(histories);
  }

  String formatDate(String dateString) {
    final date = DateTime.parse(dateString);

    final formatter =
        DateFormat('d MMMM yyyy', 'id_ID'); // 'id_ID' = bahasa Indonesia
    return formatter.format(date);
  }

// Helper method untuk status chip
  Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'telat':
        return Colors.orange;
      case 'absen':
        return Colors.red;
      default:
        return Colors.green;
    }
  }

  Future<void> refreshHistory() async {
    isLoading.value = true;
    histories.clear();
    filteredHistories.clear();
    await loadHistory();
    isLoading.value = false;
    // update();
  }

  Future<void> loadHistory() async {
    try {
      var response = await AttendanceService().getAttendancesUser();

      if (response.data['data'] != null) {
        histories
            .assignAll(List<Map<String, dynamic>>.from(response.data['data']));
      }
      filteredHistories.assignAll(histories);
      isLoading.value = false;
      hasError.value = false;
    } catch (e) {
      isLoading.value = false;
      hasError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
