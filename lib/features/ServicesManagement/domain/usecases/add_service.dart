// domain/usecases/add_service.dart
import '../entities/ServiceEntity.dart';
import '../repositories/services_repository.dart';

class AddServiceUseCase {
  final ServicesRepository repository;

  AddServiceUseCase(this.repository);

  Future<ServiceEntity> call(String name, String? description) {
    return repository.addService(name, description);
  }
}
