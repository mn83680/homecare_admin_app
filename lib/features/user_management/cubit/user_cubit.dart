// lib/features/user_management/cubit/user_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/usecases/get_users_usecase.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final GetUsersUseCase _getUsersUseCase;

  UserCubit(this._getUsersUseCase) : super(UserInitial());

  void fetchUsers() async {
    emit(UserLoading());
    try {
      final users = await _getUsersUseCase.call();
      emit(UserLoaded(users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}