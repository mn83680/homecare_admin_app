import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../../../core/auth_client.dart';
import '../../cubit/services_cubit.dart';
import '../../cubit/services_state.dart';
import '../../data/datasources/services_remote_data_source.dart';
import '../../data/repositories/services_repository_impl.dart';
import '../../domain/usecases/get_services.dart';
import '../../domain/usecases/add_service.dart';
import '../../domain/usecases/delete_service.dart';
import '../../domain/usecases/update_service.dart';
import '../widgets/services_data_table.dart';
import '../../../../../core/colors.dart';

class ServicesManagementScreen extends StatefulWidget {
  const ServicesManagementScreen({super.key});

  @override
  State<ServicesManagementScreen> createState() =>
      _ServicesManagementScreenState();
}

class _ServicesManagementScreenState extends State<ServicesManagementScreen> {
  late final Dio _dio;
  late final ServicesRemoteDataSource _remoteDataSource;
  late final ServicesRepositoryImpl _repository;
  late final GetServicesUseCase _getServicesUseCase;
  late final AddServiceUseCase _addServiceUseCase;
  late final DeleteServiceUseCase _deleteServiceUseCase;
  late final UpdateServiceUseCase _updateServiceUseCase;

  @override
  void initState() {
    super.initState();

    // ✅ استخدام ApiClient بدلاً من Dio المباشر
    _dio = ApiClient.create();

    _remoteDataSource = ServicesRemoteDataSource(_dio);
    _repository = ServicesRepositoryImpl(_remoteDataSource);
    _getServicesUseCase = GetServicesUseCase(_repository);
    _addServiceUseCase = AddServiceUseCase(_repository);
    _deleteServiceUseCase = DeleteServiceUseCase(_repository);
    _updateServiceUseCase = UpdateServiceUseCase(_repository);
  }

  @override
  void dispose() {
    _dio.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ServicesCubit>(
      create: (_) => ServicesCubit(
        getServicesUseCase: _getServicesUseCase,
        addServiceUseCase: _addServiceUseCase,
        deleteServiceUseCase: _deleteServiceUseCase,
        updateServiceUseCase: _updateServiceUseCase,
      )..fetchServices(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'إدارة الخدمات',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColoer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => BlocProvider.value(
                        value: context.read<ServicesCubit>(),
                        child: AddServiceDialog(
                          cubit: context.read<ServicesCubit>(),
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة خدمة'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColoer,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: BlocBuilder<ServicesCubit, ServicesState>(
                    builder: (context, state) {
                      if (state is ServicesLoading) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.mainColoer,
                          ),
                        );
                      } else if (state is ServicesLoaded) {
                        return ServicesList(
                          services: state.services,
                          onDelete: (id) {
                            context.read<ServicesCubit>().deleteService(id);
                          },
                          onEdit: (service) {
                            // TODO: Implement edit dialog logic
                          },
                        );
                      } else if (state is ServicesError) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'خطأ: ${state.message}',
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 16),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () =>
                                    context.read<ServicesCubit>().fetchServices(),
                                child: const Text('إعادة المحاولة'),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return const Center(
                          child: Text(
                            'لا توجد بيانات',
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AddServiceDialog extends StatelessWidget {
  final ServicesCubit cubit;

  const AddServiceDialog({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final descriptionController = TextEditingController();

    return AlertDialog(
      title: const Text(
        'إضافة خدمة جديدة',
        textDirection: TextDirection.rtl,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextField(
              controller: nameController,
              textAlign: TextAlign.right,
              decoration: const InputDecoration(
                labelText: 'اسم الخدمة',
                labelStyle: TextStyle(
                  color: AppColors.mainColoer,
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                  BorderSide(color: AppColors.mainColoer, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              textAlign: TextAlign.right,
              decoration: const InputDecoration(
                labelText: 'الوصف',
                labelStyle: TextStyle(
                  color: AppColors.mainColoer,
                ),
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                  BorderSide(color: AppColors.mainColoer, width: 2),
                ),
              ),
              maxLines: 3,
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: const Text(
            'إلغاء',
            style: TextStyle(color: Colors.red),
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        ElevatedButton(
          child: const Text('إضافة'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.mainColoer,
            foregroundColor: Colors.white,
          ),
          onPressed: () async {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const AlertDialog(
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(
                      color: AppColors.mainColoer,
                    ),
                    SizedBox(height: 16),
                    Text("جاري إضافة الخدمة..."),
                  ],
                ),
              ),
            );

            try {
              final name = nameController.text.trim();
              final description =
              descriptionController.text.trim().isEmpty
                  ? ""
                  : descriptionController.text.trim();

              await cubit.addService(name, description);

              Navigator.of(context).pop(); // إغلاق التحميل
              Navigator.of(context).pop(); // إغلاق نافذة الإضافة

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    '✅ تم إضافة الخدمة بنجاح!',
                    textDirection: TextDirection.rtl,
                  ),
                  backgroundColor: Colors.green,
                ),
              );
            } catch (e) {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '❌ فشل في إضافة الخدمة: $e',
                    textDirection: TextDirection.rtl,
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
