// lib/user_management/data/datasources/user_remote_data_source.dart

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';

abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;

  UserRemoteDataSourceImpl(this.dio);

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dio.get('/users/users/');

      debugPrint('📥 API Response Status Code: ${response.statusCode}');
      debugPrint('📥 API Response Data: ${response.data}');

      if (response.statusCode == 200) {
        if (response.data != null && response.data is Map<String, dynamic>) {
          final results = response.data['results'] as List<dynamic>;
          return results.map((e) => UserModel.fromJson(e)).toList();
        } else {
          throw Exception('API response is not in the expected format.');
        }
      } else {
        throw Exception('Failed to load users with status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      debugPrint("❌ DioException Type: ${e.type}");
      debugPrint("❌ DioException Message: ${e.message}");
      debugPrint("❌ DioException Response Data: ${e.response?.data}");
      throw Exception('Failed to load users: Request error.');
    } catch (e) {
      debugPrint("❌ Generic Exception: $e");
      throw Exception('Unknown error while parsing user data.');
    }
  }

}
