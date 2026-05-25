import 'package:dio/dio.dart';
import 'interceptors.dart';

class DioClient {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://api.yourapp.com",
      connectTimeout: const Duration(seconds: 10),
    ),
  );

  DioClient() {
    dio.interceptors.add(AuthInterceptor());
  }
}
