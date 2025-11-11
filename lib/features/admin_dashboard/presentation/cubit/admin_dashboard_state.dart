import 'package:equatable/equatable.dart';
import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';

abstract class AdminDashboardState extends Equatable {
  const AdminDashboardState();

  @override
  List<Object> get props => [];
}

class AdminDashboardInitial extends AdminDashboardState {}

class AdminDashboardLoading extends AdminDashboardState {}

class AdminDashboardLoaded extends AdminDashboardState {
  final List<AdminUser> users;

  const AdminDashboardLoaded({required this.users});

  @override
  List<Object> get props => [users];
}

class AdminDashboardError extends AdminDashboardState {
  final String message;

  const AdminDashboardError({required this.message});

  @override
  List<Object> get props => [message];
}

class AdminDashboardActionSuccess extends AdminDashboardState {
  final String message;

  const AdminDashboardActionSuccess({required this.message});

  @override
  List<Object> get props => [message];
}
