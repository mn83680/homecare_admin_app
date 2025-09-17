import '../repossitory/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  /// ✅ يستدعي login من repository
  Future<String> execute(String email, String password) async {
    return await repository.login(email, password);
  }
}
