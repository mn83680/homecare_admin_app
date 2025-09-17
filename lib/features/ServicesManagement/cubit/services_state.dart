// lib/features/services_management/cubit/services_state.dart

import 'package:equatable/equatable.dart';
import '../domain/entities/ServiceEntity.dart';

abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<ServiceEntity> services;
  // ✅ خاصية اختيارية لمعرفة العملية التي تمت بنجاح (لإظهار SnackBar)
  final String? successMessage;

  const ServicesLoaded(this.services, {this.successMessage});

  @override
  List<Object> get props => [services, successMessage ?? ''];
}

class ServicesError extends ServicesState {
  final String message;
  // ✅ خاصية اختيارية لمعرفة إذا كان الخطأ من عملية الحذف
  final bool fromDelete;

  const ServicesError(this.message, {this.fromDelete = false});

  @override
  List<Object> get props => [message, fromDelete];
}