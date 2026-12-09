import 'package:landingpage/model/user_model.dart';
import 'package:landingpage/repository/user_repo.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo userRepo;

  UserViewModel({required this.userRepo}) {
    loadUserSession();
  }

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

  // SharedPreferences Session Helpers
  Future<void> saveUserSession(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', uid);
    setUserId(uid);
  }

  Future<void> loadUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUid = prefs.getString('userId');
    if (savedUid != null) {
      _userId = savedUid;
      notifyListeners();
    }
  }

  Future<void> clearUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    setUserId("");
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setErrorMessage(null);
    try {
      final uid = await userRepo.login(email, password);
      await saveUserSession(uid);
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
      await saveUserSession(uid);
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
      await clearUserSession();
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
