import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';

abstract class AdminRepository {
  Future<List<AdminUser>> getAllUsers();
  Future<AdminUser> createUserProfile(AdminUser user);
  Future<AdminUser> updateUserProfile(AdminUser user);
  Future<void> deleteUserProfile(String id);
}
