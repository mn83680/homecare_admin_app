import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/auth_client.dart';
import 'features/ServicesManagement/cubit/services_cubit.dart';
import 'features/ServicesManagement/data/datasources/services_remote_data_source.dart';
import 'features/ServicesManagement/data/repositories/services_repository_impl.dart';
import 'features/ServicesManagement/domain/usecases/add_service.dart';
import 'features/ServicesManagement/domain/usecases/delete_service.dart';
import 'features/ServicesManagement/domain/usecases/get_services.dart';
import 'features/ServicesManagement/domain/usecases/update_service.dart';
import 'features/login/presentaion/screen/login_screen.dart';

void main() {
  // Dio لخدمات Services (9000/api)
  final apiDio = ApiClient.create();
  final servicesRemoteDataSource = ServicesRemoteDataSource(apiDio);
  final servicesRepository = ServicesRepositoryImpl(servicesRemoteDataSource);

  final getServicesUseCase = GetServicesUseCase(servicesRepository);
  final addServiceUseCase = AddServiceUseCase(servicesRepository);
  final deleteServiceUseCase = DeleteServiceUseCase(servicesRepository);
  final updateServiceUseCase = UpdateServiceUseCase(servicesRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ServicesCubit>(
          create: (context) => ServicesCubit(
            getServicesUseCase: getServicesUseCase,
            addServiceUseCase: addServiceUseCase,
            deleteServiceUseCase: deleteServiceUseCase,
            updateServiceUseCase: updateServiceUseCase,
          )..fetchServices(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HomeCare Pro Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF4F7FC),
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6F42C1)),
        useMaterial3: true,
      ),
      home: const LoginPage(), // ✅ البداية تسجيل الدخول
    );
  }
}
