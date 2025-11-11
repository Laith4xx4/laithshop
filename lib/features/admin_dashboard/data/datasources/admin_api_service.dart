import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:laithshop/features/admin_dashboard/data/models/user_profile_model.dart';

class AdminApiService {
  final String _baseUrl = 'http://192.168.100.66:5086/api/UserProfiles';

  Future<List<UserProfileModel>> getAllUserProfiles() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => UserProfileModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load user profiles');
    }
  }

  Future<UserProfileModel> createUserProfile(UserProfileModel user) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(user.toCreateModel()),
    );

    if (response.statusCode == 201) {
      return UserProfileModel.fromJson(json.decode(response.body));

    } else {
      throw Exception('Failed to create user profile');
    }

  }

  Future<UserProfileModel> updateUserProfile(UserProfileModel user) async {
    final response = await http.put(
      Uri.parse('$_baseUrl/${user.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(user.toJson()),
    );

    if (response.statusCode == 200) {
      return UserProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update user profile');
    }
  }

  Future<void> deleteUserProfile(String id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode != 204) {
      throw Exception('Failed to delete user profile');
    }
  }
}
