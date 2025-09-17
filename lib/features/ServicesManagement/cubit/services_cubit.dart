import 'package:flutter_bloc/flutter_bloc.dart';

import '../domain/entities/ServiceEntity.dart';
import '../domain/usecases/add_service.dart';
import '../domain/usecases/delete_service.dart';
import '../domain/usecases/get_services.dart';
import '../domain/usecases/update_service.dart';
import 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final GetServicesUseCase getServicesUseCase;
  final AddServiceUseCase addServiceUseCase;
  final DeleteServiceUseCase deleteServiceUseCase;
  final UpdateServiceUseCase updateServiceUseCase;

  List<ServiceEntity> _services = [];

  ServicesCubit({
    required this.getServicesUseCase,
    required this.addServiceUseCase,
    required this.deleteServiceUseCase,
    required this.updateServiceUseCase,
  }) : super(ServicesInitial());

  Future<void> fetchServices() async {
    emit(ServicesLoading());
    try {
      final services = await getServicesUseCase();
      _services = services;
      emit(ServicesLoaded(services));
    } catch (e) {
      emit(ServicesError("Failed to fetch services: ${e.toString()}"));
    }
  }

  Future<void> addService(String name, String description) async {
    try {
      final newService = await addServiceUseCase(name, description);
      _services.add(newService);
      // ✅ إصدار نسخة جديدة من القائمة مع رسالة نجاح
      emit(ServicesLoaded([..._services], successMessage: 'تمت إضافة الخدمة بنجاح!'));
    } catch (e) {
      emit(ServicesError("Failed to add service: ${e.toString()}"));
      rethrow;
    }
  }

  Future<void> deleteService(int id) async {
    try {
      await deleteServiceUseCase(id);
      _services.removeWhere((service) => service.id == id);
      // ✅ إصدار نسخة جديدة من القائمة بعد الحذف مع رسالة نجاح
      emit(ServicesLoaded([..._services], successMessage: 'تم حذف الخدمة بنجاح!'));
    } catch (e) {
      // ✅ إصدار خطأ مع تحديد أن مصدره هو عملية الحذف
      emit(ServicesError("Failed to delete service: ${e.toString()}", fromDelete: true));
    }
  }

  Future<void> updateService(ServiceEntity service) async {
    try {
      await updateServiceUseCase(service);
      final index = _services.indexWhere((s) => s.id == service.id);
      if (index != -1) {
        _services[index] = service;
      }
      // ✅ إصدار نسخة جديدة من القائمة بعد التحديث مع رسالة نجاح
      emit(ServicesLoaded([..._services], successMessage: 'تم تحديث الخدمة بنجاح!'));
    } catch (e) {
      emit(ServicesError("Failed to update service: ${e.toString()}"));
    }
  }
}