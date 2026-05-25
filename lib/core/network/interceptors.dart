import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await getToken();

    options.headers["Authorization"] = "Bearer $token";

    return handler.next(options);
  }

  Future<String> getToken() async {
    // Implement actual token retrieval mechanism
    return "dummy_token";
  }
}
