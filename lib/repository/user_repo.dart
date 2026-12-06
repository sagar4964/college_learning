import 'package:landingpage/model/user_model.dart';

abstract class UserRepo {
  Future<String> login(String email, String password);
  Future<void> forgetPassword(String email);
  Future<void> logout();
  //authentication
  Future<String> register(String email, String password);

  //database
  Future<void> addUser(String id, UserModel model);
  Future<void> editProfile(String id, UserModel model);
  Future<void> deleteUser(String id);
  Future<UserModel> getUserById(String id);
  Future<List<UserModel>> getAllUser();
}
