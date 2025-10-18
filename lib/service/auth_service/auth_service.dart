import 'package:dio/dio.dart';
import 'package:hyper_ui/env.dart';

import '../../core.dart';

class AuthService {
  Future login({
    required String employeeId,
    required String password,
  }) async {
    try {
      var response = await Dio().post(
        "$baseUrl/auth/login",
        options: Options(
          validateStatus: (status) => true,
          headers: {
            "Content-Type": "application/json",
          },
        ),
        data: {
          "employee_id": employeeId,
          "password": password,
        },
      );

      final setCookie = response.headers['set-cookie'];
      print(setCookie);
      if (setCookie != null) {
        String xsrfToken = '';
        String laravelSession = '';

        for (var cookie in setCookie) {
          if (cookie.startsWith('XSRF-TOKEN=')) {
            xsrfToken = cookie.split(';')[0].split('=')[1];
          } else if (cookie.startsWith('laravel_session=')) {
            laravelSession = cookie.split(';')[0].split('=')[1];
          }
        }
        DBService.set("XSRF-TOKEN", xsrfToken);
        DBService.set("laravel_session", laravelSession);
      }

      return response;
    } on Exception catch (err) {
      throw Exception(err);
    }
  }

  Future logout() async {
    try {
      var response = await DioService.req.post(
        "$baseUrl/auth/logout/",
      );
      return response;
    } catch (err) {
      throw Exception(err);
    }
  }
}
