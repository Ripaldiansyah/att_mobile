import '../../core.dart';
import '../dio_service/dio_service.dart';

class AttendanceService {
  Future checkin({
    required String secretKey,
    required String userId,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'secret_key': secretKey,
        'user_id': userId,
      });

      var response = await DioService.req.post(
        "$baseUrl/attendances/checkin/",
        data: formData,
      );

      return response;
    } catch (err) {
      rethrow;
    }
  }

  Future checkOut({
    required String secretKey,
    required String userId,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'secret_key': secretKey,
        'user_id': userId,
      });

      var response = await DioService.req.post(
        "$baseUrl/attendances/checkout/",
        data: formData,
      );

      return response;
    } catch (err) {
      rethrow;
    }
  }

  Future getAttendances() async {
    try {
      var response = await DioService.req.get(
        "$baseUrl/attendances",
      );
      return response;
    } catch (err) {
      rethrow;
    }
  }

  Future getAttendancesUser() async {
    try {
      var response = await DioService.req.get(
        "$baseUrl/attendances/v2",
      );
      return response;
    } catch (err) {
      rethrow;
    }
  }
}
