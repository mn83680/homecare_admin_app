// lib/features/login/cubit/login_state.dart
part of 'login_cubit.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

// تعديل LoginSuccess ليقبل الـ token
class LoginSuccess extends LoginState {
  final String token;
  LoginSuccess(this.token);
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure(this.error);
}
