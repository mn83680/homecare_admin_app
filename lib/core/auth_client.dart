import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'local_storage_service.dart';

/// ✅ مخصص لتسجيل الدخول فقط
class AuthClient {
  static Dio create() {
    return Dio(
      BaseOptions(
        //baseUrl: "http://10.160.91.8:8000",
        baseUrl: "http://192.168.10.69:8000",
        // baseUrl: "http://192.168.1.108:8000", // User Management Service
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
  }
}

/// ✅ مخصص للخدمات الأخرى (Services / Tasks)
class ApiClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "http://192.168.10.69:9000/api/",
        //baseUrl: "http://10.160.91.8:9000/api/", // أو البورت المناسب إذا كان لديك خادم ثاني
        //baseUrl: "http://192.168.1.108:9000/api/",
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );

    final storage = LocalStorageService();

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await storage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Token $token';
          }

          // Debug
          debugPrint("🟡 Sending request to: ${options.uri}");
          debugPrint("🟡 Headers: ${options.headers}");

          return handler.next(options);
        },
        onError: (e, handler) {
          debugPrint("❌ Dio Error: ${e.message}");
          return handler.next(e);
        },

      ),
    );

    return dio;
  }
}
