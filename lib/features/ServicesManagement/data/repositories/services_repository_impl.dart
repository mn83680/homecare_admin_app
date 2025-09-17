import '../../domain/entities/ServiceEntity.dart';
import '../../domain/repositories/services_repository.dart';
import '../datasources/services_remote_data_source.dart';
import '../models/service_model.dart'; // لازم يكون عندك هذا الموديل للتحويل

class ServicesRepositoryImpl implements ServicesRepository {
  final ServicesRemoteDataSource remoteDataSource;

  ServicesRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<ServiceEntity>> getServices() => remoteDataSource.fetchServices();

  @override
  Future<ServiceEntity> addService(String name, String? description) =>
      remoteDataSource.addService(name, description);

  @override
  Future<void> deleteService(int id) => remoteDataSource.deleteService(id);

  @override
  Future<ServiceEntity> updateService(ServiceEntity service) async {
    final model = ServiceModel.fromEntity(service); // 🔁 تحويل Entity → Model
    final updatedModel = await remoteDataSource.updateService(model);
    return updatedModel.toEntity(); // 🔁 تحويل Model → Entity
  }
}
