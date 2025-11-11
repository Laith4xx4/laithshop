import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';
import 'package:laithshop/features/admin_dashboard/domain/repositories/admin_repository.dart';

class UpdateUserProfile {
  final AdminRepository repository;

  UpdateUserProfile(this.repository);

  Future<AdminUser> call(AdminUser user) {
    return repository.updateUserProfile(user);
  }
}
