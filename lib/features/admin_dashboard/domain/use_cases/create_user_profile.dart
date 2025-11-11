import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';
import 'package:laithshop/features/admin_dashboard/domain/repositories/admin_repository.dart';

class CreateUserProfile {
  final AdminRepository repository;

  CreateUserProfile(this.repository);

  Future<AdminUser> call(AdminUser user) {
    return repository.createUserProfile(user);
  }
}
