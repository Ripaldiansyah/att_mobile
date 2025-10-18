import '../../core.dart';

class DioService {
  static final Dio dio = _initDio();

  static Dio _initDio() {
    final dio = Dio();

    dio.interceptors.add(InterceptorsWrapper(onRequest: (options, handler) {
      options.headers['Cookie'] = 'XSRF-TOKEN=${DBService.get("XSRF-TOKEN")};'
          'laravel_session=${DBService.get("laravel_session")}';
      options.connectTimeout = Duration(seconds: 2);
      options.headers['Authorization'] = 'Bearer $token';
      return handler.next(options);
    }));

    return dio;
  }

  static Dio get req => dio;
}
