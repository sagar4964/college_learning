// ignore_for_file: strict_top_level_inference

import '../model/user_model.dart';

abstract class UserRepo {
  Future<String> login(String email, String password);
  Future<String> register(String email, String password);
  Future<void> addUser(String id, UserModel model);

  Future<void> forgetPassword(String email);
  Future<void> editProfile(String id, UserModel model);
  Future<void> deleteUser(String id);
  Future<UserModel> getUserById(String id);
  Future<List<UserModel>> getAllUser();
  Future<void> logout();
}
