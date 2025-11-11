import 'package:laithshop/features/admin_dashboard/domain/repositories/admin_repository.dart';

class DeleteUserProfile {
  final AdminRepository repository;

  DeleteUserProfile(this.repository);

  Future<void> call(String id) {
    return repository.deleteUserProfile(id);
  }
}
