import 'package:laithshop/features/admin_dashboard/domain/entities/admin_user.dart';

class UserProfileModel extends AdminUser {
  UserProfileModel({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String address,
    required bool isActive,
  }) : super(
         id: id,
         email: email,
         firstName: firstName,
         lastName: lastName,
         phoneNumber: phoneNumber,
         address: address,
         isActive: isActive,
       );

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['userProfileId'].toString(),
      email: json['email'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      address: json['address'] as String,
      isActive: json['isActive'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userProfileId': id,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'address': address,
      'isActive': isActive,
    };
  }

  Map<String, dynamic> toCreateModel() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phoneNumber': phoneNumber,
      'address': address,
      'isActive': isActive,
    };
  }
}
