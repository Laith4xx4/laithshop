import 'package:laithshop/features/admin_dashboard/data/datasources/admin_api_service.dart';
import 'package:laithshop/features/admin_dashboard/data/models/user_profile_model.dart';
import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';
import 'package:laithshop/features/admin_dashboard/domain/repositories/admin_repository.dart';

class AdminRepositoryImpl implements AdminRepository {
  final AdminApiService remoteDataSource;

  AdminRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<AdminUser>> getAllUsers() async {
    final userProfileModels = await remoteDataSource.getAllUserProfiles();
    return userProfileModels.map((model) => model as AdminUser).toList();
  }

  @override
  Future<AdminUser> createUserProfile(AdminUser user) async {
    final userProfileModel = UserProfileModel(
      id: user.id,
      email: user.email,
      firstName: user.firstName,
      lastName: user.lastName,
      phoneNumber: user.phoneNumber,
      address: user.address,
      isActive: user.isActive,
    );
    final createdModel = await remoteDataSource.createUserProfile(userProfileModel);
    return createdModel as AdminUser;
  }

  @override
  Future<AdminUser> updateUserProfile(AdminUser user) async {
    final userProfileModel = UserProfileModel(
      id: user.id,
      email: user.email,
      firstName: user.firstName,
      lastName: user.lastName,
      phoneNumber: user.phoneNumber,
      address: user.address,
      isActive: user.isActive,
    );
    final updatedModel = await remoteDataSource.updateUserProfile(userProfileModel);
    return updatedModel as AdminUser;
  }

  @override
  Future<void> deleteUserProfile(String id) async {
    await remoteDataSource.deleteUserProfile(id);
  }
}
