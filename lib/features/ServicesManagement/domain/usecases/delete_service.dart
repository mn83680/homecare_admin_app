import '../repositories/services_repository.dart';

class DeleteServiceUseCase {
  final ServicesRepository repository;

  DeleteServiceUseCase(this.repository);

  Future<void> call(int id) {
    return repository.deleteService(id);
  }
}
