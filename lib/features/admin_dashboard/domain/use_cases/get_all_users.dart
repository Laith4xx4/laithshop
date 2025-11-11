import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';
import 'package:laithshop/features/admin_dashboard/domain/repositories/admin_repository.dart';

class GetAllUsers {
  final AdminRepository repository;

  GetAllUsers(this.repository);

  Future<List<AdminUser>> call() {
    return repository.getAllUsers();
  }
}
