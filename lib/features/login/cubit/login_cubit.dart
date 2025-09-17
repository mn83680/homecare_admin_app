// lib/features/login/cubit/login_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/usecases/login_usecase.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase loginUseCase;

  LoginCubit(this.loginUseCase) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final token = await loginUseCase.execute(email, password);
      emit(LoginSuccess(token)); // الآن LoginSuccess يقبل token
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
