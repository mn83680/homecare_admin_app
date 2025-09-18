import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import '../../../../core/auth_client.dart';
import '../../cubit/user_cubit.dart';
import '../../cubit/user_state.dart';
import '../../data/datasources/user_remote_data_source.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/usecases/get_users_usecase.dart';
import '../widgets/user_info_card.dart';
import '../../../../../core/colors.dart';
import '../../domain/entities/user_entity.dart';

// --- الشاشة الرئيسية ---
class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserCubit>(
      create: (context) {
        final Dio apiClient = AuthClient.create();
        final UserRemoteDataSource remoteDataSource =
        UserRemoteDataSourceImpl(apiClient);
        final UserRepositoryImpl repository =
        UserRepositoryImpl(remoteDataSource);
        final GetUsersUseCase getUsersUseCase = GetUsersUseCase(repository);
        return UserCubit(getUsersUseCase)..fetchUsers();
      },
      child: const _UserManagementView(),
    );
  }
}

// --- واجهة المستخدم (Stateful) ---
class _UserManagementView extends StatefulWidget {
  const _UserManagementView();

  @override
  State<_UserManagementView> createState() => _UserManagementViewState();
}

class _UserManagementViewState extends State<_UserManagementView> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedRole = 'الكل';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _translateRole(String role) {
    switch (role.toLowerCase()) {
      case 'admin':
        return 'المسؤول';
      case 'user':
        return 'المستخدم';
      case 'provider':
        return 'البروفايدر';
      default:
        return role;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إدارة المستخدمين',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.mainColoer,
              ),
            ),
            const SizedBox(height: 20),

            // البحث والفلترة
            Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'ابحث عن مستخدم بالاسم...',
                        prefixIcon: const Icon(Icons.search,
                            color: AppColors.mainColoer),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding:
                        const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedRole,
                        icon: const Icon(Icons.filter_list,
                            color: AppColors.mainColoer),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedRole = newValue!;
                          });
                        },
                        items: <String>['الكل', 'المسؤول', 'المستخدم', 'البروفايدر']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value,
                                style: const TextStyle(color: Colors.black87)),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // عرض المستخدمين
            Expanded(
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {
                    if (state is UserLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                            color: AppColors.mainColoer),
                      );
                    } else if (state is UserLoaded) {
                      final List<UserEntity> filteredUsers = state.users
                          .where((user) {
                        final searchLower =
                        _searchController.text.toLowerCase();
                        final fullName =
                        '${user.firstName} ${user.lastName}'.toLowerCase();
                        final nameMatches = fullName.contains(searchLower);
                        final roleMatches = _selectedRole == 'الكل' ||
                            _translateRole(user.role) == _selectedRole;
                        return nameMatches && roleMatches;
                      }).toList();

                      if (filteredUsers.isEmpty) {
                        return const Center(
                          child: Text(
                            'لا يوجد مستخدمون مطابقون',
                            style:
                            TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        );
                      }

                      return GridView.builder(
                        gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 400,
                          childAspectRatio: 3 / 2.3,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                        ),
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          return UserInfoCard(
                            user: user,
                            onDeactivate: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(
                                        'سيتم إلغاء تنشيط ${user.firstName} لاحقًا')),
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
                            Text('خطأ: ${state.message}',
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 16)),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () =>
                                  context.read<UserCubit>().fetchUsers(),
                              child: const Text('إعادة المحاولة'),
                            ),
                          ],
                        ),
                      );
                    } else {
                      return const Center(
                        child: Text('لا توجد بيانات',
                            style:
                            TextStyle(fontSize: 18, color: Colors.grey)),
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
