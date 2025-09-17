// data/datasources/services_remote_data_source.dart

import 'package:dio/dio.dart';
import '../models/service_model.dart';

class ServicesRemoteDataSource {
  final Dio dio;
  ServicesRemoteDataSource(this.dio);

  final String baseUrl = "service-categories/";

  Future<List<ServiceModel>> fetchServices() async {
    try {
      final response = await dio.get(baseUrl);

      if (response.data != null && response.data is Map) {
        // ✅ تم التغيير: ابحث عن مفتاح 'data' بدلاً من 'results'
        if (response.data.containsKey('data')) {
          final List<dynamic> servicesJson = response.data['data'] as List<dynamic>;
          return servicesJson.map((json) => ServiceModel.fromJson(json)).toList();
        } else {
          print("Error: 'data' key not found in API response.");
          return [];
        }
      } else {
        print("Error: API response is null or not a Map.");
        return [];
      }
    } on DioException catch (e) {
      print("Dio error during fetch services: $e");
      return [];
    } catch (e) {
      print("An unexpected error occurred: $e");
      return [];
    }
  }

  Future<ServiceModel> addService(String name, String? description) async {
    final response = await dio.post(baseUrl, data: {
      "name": name,
      "description": description,
    });
    return ServiceModel.fromJson(response.data);
  }

  Future<void> deleteService(int id) async {
    await dio.delete("$baseUrl$id/");
  }

  Future<ServiceModel> updateService(ServiceModel service) async {
    final response = await dio.put(
      "$baseUrl${service.id}/",
      data: service.toJson(),
    );
    return ServiceModel.fromJson(response.data);
  }
}