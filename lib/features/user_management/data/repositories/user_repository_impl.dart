import '../../domain/repositories/user_repository.dart';
import '../datasources/user_remote_data_source.dart';
import '../../domain/entities/user_entity.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<UserEntity>> getUsers() async {
    final users = await remoteDataSource.getUsers();
    return users.map((e) => e).toList();
  }
}