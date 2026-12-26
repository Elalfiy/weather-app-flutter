import 'package:dio/dio.dart';

class Api {
  static const baseUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:5160');

  static final Dio dio = Dio(BaseOptions(
    baseUrl: '$baseUrl/api',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  static String error(Object e) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is String && data.isNotEmpty) return data;
      if (e.response == null) return "Can't reach the server, is the API running?";
    }
    return 'Something went wrong';
  }
}
