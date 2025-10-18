import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core.dart';
import '../../../service/attendance_service/attendance_service.dart';

class AttendanceController extends GetxController {
  var isLoading = true.obs;
  var error = "".obs;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  // Lokasi kantor (contoh Bandung)
  var officePosition = Rx<LatLng>(LatLng(-6.3922977, 106.7951368));
  var radiusMeter = 200.0.obs;
  // MobileScannerController controllerQR = MobileScannerController();
  final MobileScannerController controllerQR = MobileScannerController(
    facing: CameraFacing.back,
    detectionSpeed: DetectionSpeed.noDuplicates,
    detectionTimeoutMs: 250,
    formats: [BarcodeFormat.qrCode],
    returnImage: false,
    invertImage: false,
    autoZoom: true,
  );
  // Lokasi user
  var userPosition = Rxn<LatLng>();
  var result = Rxn<Barcode>();

  // Status
  var canCheckIn = false.obs;
  var currentDistance = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadLocation();
  }

  var isScanned = false.obs; // flag biar cuma scan sekali

  Future<void> onQRViewCreated(BarcodeCapture barcode, bool isCheckin) async {
    if (isScanned.value) return; // kalau sudah scan, abaikan event berikutnya

    if (barcode.barcodes.isNotEmpty) {
      isScanned.value = true; // tandai sudah scan
      result.value = barcode.barcodes.first;

      try {
        // Parse string QR jadi Map
        final qrData = jsonDecode(result.value!.rawValue!);

        // Ambil field dari JSON
        final secretKey = qrData["secret_key"];
        final userId = qrData["id"];

        var response = isCheckin
            ? await AttendanceService().checkin(
                secretKey: secretKey,
                userId: userId,
              )
            : await AttendanceService().checkOut(
                secretKey: secretKey,
                userId: userId,
              );

        Get.back(result: true);
      } on DioException catch (err) {
        if (err.response != null && err.response?.data != null) {
          final message = err.response?.data["message"] ?? "Terjadi kesalahan";
          Get.back(result: message);
        } else {
          Get.back(result: "Tidak ada respon server");
        }
      }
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

    currentDistance.value = meter;
    canCheckIn.value = meter <= radiusMeter.value;
  }
}
