import 'dart:convert';

import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

import '../../../core.dart';
import '../../../service/attendance_service/attendance_service.dart';

class DashboardController extends GetxController {
  var isLoading = true.obs;
  var error = "".obs;

  // Lokasi kantor (contoh Bandung)
  var officePosition = Rx<LatLng>(LatLng(-6.3925217, 106.79452));
  var radiusMeter = 40.0.obs;
  final mapController = MapController();

  // Lokasi user
  var userPosition = Rxn<LatLng>();

  // Status
  var canCheckIn = false.obs;
  var currentDistance = 0.0.obs;

//dashboard status
  var totalPresent = 0.obs;
  var totalAbsent = 0.obs;
  var totalLateness = 0.obs;
  var isCheckin = true.obs;
  var isCheckOut = true.obs;
  var checkinTime = "".obs;
  var checkOutTime = "".obs;

  @override
  void onInit() {
    super.onInit();
    getDashboard();
  }

  Future<void> checkin() async {
    var result = await Get.to(() => AttendanceView(
          isCheckin: true,
        ));

    if (result == true) {
      snackbarSuccess(message: "Check-in berhasil");
      isLoading.value = true;

      getDashboard();
    } else {
      {
        snackbarDanger(message: result ?? "Check-in gagal");
      }
    }
    Get.find<ReportAttendancesController>().refreshHistory();
  }

  Future<void> checkOut() async {
    var result = await Get.to(() => AttendanceView(
          isCheckin: false,
        ));

    if (result == true) {
      snackbarSuccess(message: "Check-Out berhasil");
      isLoading.value = true;
      // Get.find<ReportAttendancesController>().loadHistory();
      getDashboard();
    } else {
      {
        snackbarDanger(message: result ?? "Check-Out gagal");
      }
    }
    Get.find<ReportAttendancesController>().refreshHistory();
  }

  Future getDashboard() async {
    try {
      var response = await AttendanceService().getAttendances();

      totalPresent.value = response.data["total_kehadiran"] ?? 0;
      totalAbsent.value = response.data["total_absen"] ?? 0;
      totalLateness.value = response.data["total_telat"] ?? 0;
      isCheckin.value = response.data["isCheckin"] ?? true;
      isCheckOut.value = response.data["isCheckout"] ?? true;
      checkinTime.value = response.data["checkin_time"] ?? "";
      checkOutTime.value = response.data["checkout_time"] ?? "";
      radiusMeter.value =
          double.parse(response.data["radius"].toString()) ?? 30;
      officePosition.value = LatLng(
        double.parse(response.data["langitude"].toString()),
        double.parse(response.data["longitude"].toString()),
      );
      error.value = "";
    } catch (e) {
      error.value = "Tidak ada respon dari server";
      // throw e;
    } finally {
      loadLocation();
    }
  }

  Future<void> refreshLocation() async {
    try {
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      userPosition.value = LatLng(pos.latitude, pos.longitude);
      // print(userPosition.value);
      // Geser kamera ke lokasi user
      mapController.move(userPosition.value!, 20.0);
    } catch (e) {
      print("Error ambil lokasi: $e");
    }
  }

  Future<void> loadLocation() async {
    try {
      // Cek permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        error.value = "Izin lokasi ditolak permanen";
        isLoading.value = false;
        return;
      }

      // Ambil lokasi sekali
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      userPosition.value = LatLng(pos.latitude, pos.longitude);

      // Cek jarak ke kantor
      checkDistance();

      // Streaming update lokasi real-time
      Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best,
          distanceFilter: 1, // update jika geser 10 meter
        ),
      ).listen((Position position) {
        userPosition.value = LatLng(position.latitude, position.longitude);
        checkDistance();
      });
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void checkDistance() {
    if (userPosition.value == null) return;

    final Distance distance = const Distance();
    double meter = distance(
      userPosition.value!,
      officePosition.value,
    );

    double distanceTemp = meter - radiusMeter.value;
    currentDistance.value = distanceTemp < 0 ? 0 : distanceTemp;
    canCheckIn.value = meter <= radiusMeter.value;
  }
}
