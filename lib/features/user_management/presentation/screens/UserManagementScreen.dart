// lib/features/user_management/presentation/screens/user_management_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import '../../../../core/auth_client.dart';
import '../../cubit/user_cubit.dart';
import '../../cubit/user_state.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/usecases/get_users_usecase.dart';
import '../widgets/user_info_card.dart'; // ✅ استيراد الويدجت الجديدة
import '../../../../../core/colors.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  late final Dio _apiClient;
  late final UserRemoteDataSource _remoteDataSource;
  late final UserRepositoryImpl _repository;
  late final GetUsersUseCase _getUsersUseCase;

  @override
  void initState() {
    super.initState();
    _apiClient = AuthClient.create();
    _remoteDataSource = UserRemoteDataSourceImpl(_apiClient);
    _repository = UserRepositoryImpl(_remoteDataSource);
    _getUsersUseCase = GetUsersUseCase(_repository);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserCubit>(
      create: (_) => UserCubit(_getUsersUseCase)..fetchUsers(),
      child: Scaffold(
        backgroundColor: AppColors.cardBackground, // لون خلفية فاتح لتحسين المظهر
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- ترويسة الصفحة ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'user managemet',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColoer,
                    ),
                  ),
                  // يمكن إضافة أزرار أخرى هنا في المستقبل
                ],
              ),
              const SizedBox(height: 24),

              // --- زر إضافة مستخدم ---
              // Align(
              //   alignment: Alignment.centerRight,
              //   child: ElevatedButton.icon(
              //     onPressed: () {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         const SnackBar(content: Text('سيتم إضافة ميزة إضافة مستخدم لاحقًا')),
              //       );
              //     },
              //     icon: const Icon(Icons.add),
              //     label: const Text('إضافة مستخدم'),
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: AppColors.mainColoer,
              //       foregroundColor: Colors.white,
              //       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(8),
              //       ),
              //     ),
              //   ),
              // ),

              // --- عرض قائمة المستخدمين ---
              Expanded(
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: BlocBuilder<UserCubit, UserState>(
                    builder: (context, state) {
                      if (state is UserLoading) {
                        return const Center(
                          child: CircularProgressIndicator(color: AppColors.mainColoer),
                        );
                      } else if (state is UserLoaded) {
                        // ✅ التحقق إذا كانت القائمة فارغة
                        if (state.users.isEmpty) {
                          return const Center(
                            child: Text('لا يوجد مستخدمون لعرضهم', style: TextStyle(fontSize: 18, color: Colors.grey)),
                          );
                        }
                        // ✅ استخدام GridView.builder لعرض البطاقات
                        return GridView.builder(
                          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 400, // أقصى عرض للبطاقة قبل الانتقال لسطر جديد
                            childAspectRatio: 3 / 2.3,   // نسبة العرض إلى الارتفاع للبطاقة
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                          ),
                          itemCount: state.users.length,
                          itemBuilder: (context, index) {
                            final user = state.users[index];
                            return UserInfoCard(
                              user: user,
                              onDeactivate: () {
                                // هنا يمكنك استدعاء ميثود إلغاء التنشيط
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('سيتم إلغاء تنشيط المستخدم ${user.firstName} لاحقًا')),
                                );
                              },
                            );
                          },
                        );
                      } else if (state is UserError) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('خطأ: ${state.message}', style: const TextStyle(color: Colors.red, fontSize: 16)),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () => context.read<UserCubit>().fetchUsers(),
                                child: const Text('إعادة المحاولة'),
                              ),
                            ],
                          ),
                        );
                      } else {
                        return const Center(
                          child: Text('لا توجد بيانات', style: TextStyle(fontSize: 18, color: Colors.grey)),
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