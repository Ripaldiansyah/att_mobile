import 'package:dash_no_internet_screen/dash_no_internet_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../core.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DashboardController());
    double screenHeight = MediaQuery.of(context).size.height / 2.3;
    double containerHeight =
        screenHeight < 293 ? 293 : (screenHeight > 300 ? 300 : screenHeight);
    return Obx(() {
      if (controller.isLoading.value) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        );
      }

      if (controller.error.value.isNotEmpty) {
        ///wrap with DashNoInterNetScreen for your project any screen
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

                      // Retry Button
                      SizedBox(
                        width: double.infinity,
                        child: QButton(
                          label: "Coba lagi",
                          onPressed: () {
                            controller.getDashboard();
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Secondary Action
                    ],
                  ),
                ),
              ),
            ));
      }

      return Scaffold(
        body: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
            ),
            Container(
              height: MediaQuery.of(context).size.height / 4,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: primaryColor,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 35.0,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat Datang ${name}',
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height / 8,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: containerHeight,
                      width: MediaQuery.of(context).size.width,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(
                          Radius.circular(8.0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 24,
                            offset: Offset(0, 11),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(6.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 130,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(8.0),
                                    ),
                                    child: FlutterMap(
                                      mapController: controller.mapController,
                                      options: MapOptions(
                                        initialCenter:
                                            controller.officePosition.value,
                                        initialZoom: 18,
                                      ),
                                      children: [
                                        TileLayer(
                                          urlTemplate:
                                              "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                                          userAgentPackageName:
                                              "com.example.absensiapp",
                                        ),

                                        // Area radius kantor
                                        CircleLayer(
                                          circles: [
                                            CircleMarker(
                                              point: controller
                                                  .officePosition.value,
                                              color:
                                                  Colors.blue.withOpacity(0.2),
                                              borderStrokeWidth: 2,
                                              borderColor: Colors.blue,
                                              radius:
                                                  controller.radiusMeter.value,
                                            ),
                                          ],
                                        ),

                                        // Marker lokasi kantor
                                        MarkerLayer(
                                          markers: [
                                            Marker(
                                              point: controller
                                                  .officePosition.value,
                                              width: 60,
                                              height: 60,
                                              child: const Icon(
                                                Icons.business,
                                                color: Colors.blue,
                                                size: 40,
                                              ),
                                            ),
                                          ],
                                        ),

                                        // Marker lokasi user
                                        if (controller.userPosition.value !=
                                            null)
                                          MarkerLayer(
                                            markers: [
                                              Marker(
                                                point: controller
                                                    .userPosition.value!,
                                                width: 60,
                                                height: 60,
                                                child: const Icon(
                                                  Icons.person_pin_circle,
                                                  color: Colors.red,
                                                  size: 40,
                                                ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 5,
                                  bottom: 8,
                                  child: ElevatedButton.icon(
                                    icon: const Icon(
                                      Icons.location_on,
                                    ),
                                    label: const Text("lokasi saya"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryColor,
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () =>
                                        controller.refreshLocation(),
                                  ),
                                ),
                                if (!controller.canCheckIn.value)
                                  Positioned(
                                      right: 0,
                                      left: 0,
                                      top: 0,
                                      child: Container(
                                        color: Colors.red,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        child: Text(
                                          "Saat ini Anda diluar Area",
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      )),
                              ],
                            ),
                            const SizedBox(
                              height: 12.0,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  children: [
                                    const Icon(
                                      Icons.location_on,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Text(
                                      "Jarak ke kantor",
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Obx(() => Text(
                                          "${controller.currentDistance.value} meter",
                                          style: TextStyle(
                                            fontSize: 14.0,
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )),
                                  ],
                                ),
                                Column(
                                  children: [
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Text(
                                      "Waktu Kedatangan",
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Text(
                                      "${controller.checkinTime.value} ",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Text(
                                      "Waktu Balik",
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 4.0,
                                    ),
                                    Text(
                                      "${controller.checkOutTime.value} ",
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 8.0,
                            ),
                            if (!controller.isCheckin.value ||
                                !controller.isCheckOut.value)
                              QButton(
                                label: controller.isCheckin.value
                                    ? "Check Out"
                                    : "Check In",
                                enabled: controller.canCheckIn.value,
                                onPressed: () {
                                  controller.isCheckin.value
                                      ? controller.checkOut()
                                      : controller.checkin();
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  GridView.count(
                    padding: EdgeInsets.only(
                      top: 20,
                      left: 16,
                      right: 16,
                      bottom: 16,
                    ),
                    childAspectRatio: 1.0,
                    crossAxisCount: 3,
                    crossAxisSpacing: 6,
                    mainAxisSpacing: 6,
                    shrinkWrap: true,
                    children: <Widget>[
                      Container(
                        height: 100.0,
                        width: 100.0,
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Color(0xffe4eee4),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green,
                              blurRadius: 0,
                              offset: Offset(0, -8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width,
                              child: Text(
                                "Kehadiran",
                                style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "${controller.totalPresent.value}",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: 24.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 100.0,
                        width: 100.0,
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Color(0xffe5dadb),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red,
                              blurRadius: 0,
                              offset: Offset(0, -8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width,
                              child: Text(
                                "Absent",
                                style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "${controller.totalAbsent.value}",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 24.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 100.0,
                        width: 100.0,
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Color(0xfff4f0e6),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12.0),
                            bottomRight: Radius.circular(12.0),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange,
                              blurRadius: 0,
                              offset: Offset(0, -8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width,
                              child: Text(
                                "Telat",
                                style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              "${controller.totalLateness.value}",
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 24.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
