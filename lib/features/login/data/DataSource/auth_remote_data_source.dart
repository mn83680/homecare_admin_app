import 'package:dio/dio.dart';

class AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await dio.post(
      "/auth/login", // ✅ يستخدم baseUrl من AuthClient (8000)
      data: {
        "email": email,
        "password": password,
      },
    );

    if (response.statusCode == 200 && response.data != null) {
      return Map<String, dynamic>.from(response.data);
    } else {
      throw Exception("فشل تسجيل الدخول: ${response.statusCode}");
    }
  }
}
