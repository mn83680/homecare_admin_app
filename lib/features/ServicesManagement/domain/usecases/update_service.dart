import '../entities/ServiceEntity.dart';
import '../repositories/services_repository.dart';

class UpdateServiceUseCase {
  final ServicesRepository repository;

  UpdateServiceUseCase(this.repository);

  Future<void> call(ServiceEntity service) {
    return repository.updateService(service);
  }
}
