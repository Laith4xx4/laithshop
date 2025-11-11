import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/create_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/delete_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/get_all_users.dart';
import 'package:laithshop/features/admin_dashboard/domain/use_cases/update_user_profile.dart';
import 'package:laithshop/features/admin_dashboard/presentation/cubit/admin_dashboard_state.dart';

class AdminDashboardCubit extends Cubit<AdminDashboardState> {
  final GetAllUsers _getAllUsers;
  final CreateUserProfile _createUserProfile;
  final UpdateUserProfile _updateUserProfile;
  final DeleteUserProfile _deleteUserProfile;

  AdminDashboardCubit(
    this._getAllUsers,
    this._createUserProfile,
    this._updateUserProfile,
    this._deleteUserProfile,
  ) : super(AdminDashboardInitial());

  Future<void> loadUsers() async {
    emit(AdminDashboardLoading());
    try {
      final users = await _getAllUsers();
      emit(AdminDashboardLoaded(users: users));
    } catch (e) {
      emit(AdminDashboardError(message: e.toString()));
    }
  }

  Future<void> addUser(AdminUser user) async {
    emit(AdminDashboardLoading());
    try {
      await _createUserProfile(user);
      emit(
        const AdminDashboardActionSuccess(
          message: 'User created successfully!',
        ),
      );
      await loadUsers(); // Reload users after successful creation
    } catch (e) {
      emit(AdminDashboardError(message: e.toString()));
    }
  }

  Future<void> updateUser(AdminUser user) async {
    emit(AdminDashboardLoading());
    try {
      await _updateUserProfile(user);
      emit(
        const AdminDashboardActionSuccess(
          message: 'User updated successfully!',
        ),
      );
      await loadUsers(); // Reload users after successful update
    } catch (e) {
      emit(AdminDashboardError(message: e.toString()));
    }
  }

  Future<void> deleteUser(String id) async {
    emit(AdminDashboardLoading());
    try {
      await _deleteUserProfile(id);
      emit(
        const AdminDashboardActionSuccess(
          message: 'User deleted successfully!',
        ),
      );
      await loadUsers(); // Reload users after successful deletion
    } catch (e) {
      emit(AdminDashboardError(message: e.toString()));
    }
  }
}
