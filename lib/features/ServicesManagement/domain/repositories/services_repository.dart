// domain/repositories/services_repository.dart
import '../entities/ServiceEntity.dart';

abstract class ServicesRepository {
  Future<List<ServiceEntity>> getServices();
  Future<ServiceEntity> addService(String name, String? description);
  Future<void> deleteService(int id);
  Future<ServiceEntity> updateService(ServiceEntity service);
}
