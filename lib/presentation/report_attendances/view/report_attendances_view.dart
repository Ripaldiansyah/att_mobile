import 'package:dash_no_internet_screen/dash_no_internet_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hyper_ui/core.dart';

class ReportAttendancesView extends StatelessWidget {
  const ReportAttendancesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReportAttendancesController());

    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (controller.hasError.value) {
        return DashNoInterNetScreen(
            image: Image.asset(
              "assets/icon/no-internet.png",
              width: 220.0,
              height: 220.0,
              fit: BoxFit.fill,
            ),
            titleText: "Oops !",
            titleTextStyle: const TextStyle(
                fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
            subtitleText:
                "No Internet Connection Found. Check your connection and start again.",
            subtitleTextStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.normal,
                color: Colors.black54),
            backgroundColor: Colors.white,
            padding: const EdgeInsets.all(16.0),
            textAlign: TextAlign.center,
            spacing: 15,
            buttonTextColor: Colors.white,
            buttonColor: Colors.blue,
            buttonPadding:
                const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
            buttonText: "Try Again",
            buttonTextStyle: const TextStyle(fontSize: 16, color: Colors.white),
            buttonBorderShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            buttonHeight: 50,
            buttonWidth: 250,
            buttonStyle: ElevatedButton.styleFrom(
                elevation: 4, backgroundColor: Colors.blue),
            onInternetAvailable: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Internet connected!")),
              );
            },
            onRetryFailed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text(
                        "no internet found! please connect to internet and try again.")),
              );
            },
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Icon
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
                          "assets/icon/no-internet.png",
                          width: 220.0,
                          height: 220.0,
                          fit: BoxFit.fill,
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Title
                      Text(
                        "Tidak Terhubung",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Description
                      Text(
                        "Tidak dapat terhubung ke server. Periksa koneksi internet Anda dan coba lagi.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: QButton(
                          label: "Coba lagi",
                          onPressed: () {
                            controller.loadHistory();
                          },
                        ),
                      ),
                      // Retry Button

                      const SizedBox(height: 16),

                      // Secondary Action
                    ],
                  ),
                ),
              ),
            ));
      }

      return Scaffold(
        appBar: AppBar(
          title: const Text("History Absensi"),
          actions: const [],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children:
                    ["Semua", "Tepat Waktu", "Telat", "Absen"].map((status) {
                  return Obx(() => Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: FilterChip(
                          label: Text(status),
                          selected: controller.selectedStatus.value == status,
                          onSelected: (selected) =>
                              controller.filterData(status),
                          selectedColor: Colors.blue.shade100,
                          checkmarkColor: Colors.blue,
                        ),
                      ));
                }).toList(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (controller.filteredHistories.length != 0)
                      ListView.builder(
                        itemCount: controller.filteredHistories.length,
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          var item = controller.filteredHistories[index];
                          return Container(
                            margin: const EdgeInsets.symmetric(
                                vertical: 4, horizontal: 16),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0x19000000),
                                  blurRadius: 24,
                                  offset: Offset(0, 11),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                // Date Column
                                Container(
                                  width: 60,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        DateFormat('dd').format(
                                            DateTime.parse(item["date"])),
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                      Text(
                                        DateFormat('MMM').format(
                                            DateTime.parse(item["date"])),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 12),

                                // Time Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Text("Masuk: ",
                                              style: TextStyle(
                                                  color: Colors.grey)),
                                          Text(
                                            item["check_in_time"] ?? "-",
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Text("Keluar: ",
                                              style: TextStyle(
                                                  color: Colors.grey)),
                                          Text(
                                            item["check_out_time"] ?? "-",
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                // Status
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: controller
                                        .getStatusColor(item["status"])
                                        .withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: controller
                                          .getStatusColor(item["status"])
                                          .withOpacity(0.3),
                                    ),
                                  ),
                                  child: Text(
                                    item["status"] ?? "-",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: controller
                                          .getStatusColor(item["status"]),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    if (controller.filteredHistories.length == 0)
                      Container(
                        height: MediaQuery.of(context).size.height * 0.5,
                        width: MediaQuery.of(context).size.width,
                        child: Center(
                          child: Text(
                            "Tidak ada data",
                            style: TextStyle(
                              fontSize: 20.0,
                              // fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
