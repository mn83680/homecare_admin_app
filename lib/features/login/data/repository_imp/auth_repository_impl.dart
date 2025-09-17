import 'package:flutter/foundation.dart';
import '../../../../core/local_storage_service.dart';
import '../../domain/repossitory/auth_repository.dart';
import '../DataSource/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final LocalStorageService storage;

  AuthRepositoryImpl(this.remoteDataSource, {LocalStorageService? storage})
      : storage = storage ?? LocalStorageService();

  @override
  Future<String> login(String email, String password) async {
    final result = await remoteDataSource.login(email, password);

    debugPrint("🟢 Full login response: $result");

    final token = result['access'] ??
        result['access_token'] ??
        result['token'];

    final refresh = result['refresh'] ??
        result['refresh_token'] ??
        '';

    if (token == null) {
      throw Exception("❌ الرد من السيرفر لا يحتوي على token صالح. الرد: $result");
    }

    await storage.saveToken(token.toString(), refresh.toString());

    return token.toString();
  }
}
