import 'package:landingpage/model/user_model.dart';
import 'package:landingpage/repository/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo userRepo;

  UserViewModel({required this.userRepo});

  bool _visibility = false;
  bool get visibility => _visibility;

  void updateVisibility(bool value) {
    _visibility = value;
    notifyListeners();
  }

  bool _loading = false;

  bool get loading => _loading;

  void setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  String? _userId = "";

  String? get userId => _userId;

  void setUserId(String value) {
    _userId = value;
    notifyListeners();
  }

  String? _error = "";

  String? get error => _error;

  void setErrorMessage(String? value) {
    _error = value;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final uid = await userRepo.login(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final uid = await userRepo.register(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> logout() async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await userRepo.logout();
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await userRepo.addUser(id, model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await userRepo.deleteUser(id);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> editProfile(String id, UserModel model) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      await userRepo.editProfile(id, model);
      return true;
    } on Exception catch (e) {
      setErrorMessage(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}
