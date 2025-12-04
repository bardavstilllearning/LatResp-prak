import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Auth {
  static const String _keyUsername = 'username';
  static const String _keyIsLogin = 'isLogin';
  static const String _keyUsers = 'users';

  Future<void> login(String username) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, username);
    await prefs.setBool(_keyIsLogin, true);
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLogin) ?? false;
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLogin, false);
    await prefs.remove(_keyUsername);
  }

  Future<void> register(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersData = prefs.getStringList(_keyUsers) ?? [];

    Map<String, String> userData = {'username': username, 'password': password};

    usersData.add(jsonEncode(userData));
    await prefs.setStringList(_keyUsers, usersData);
  }

  Future<bool> isRegistered(String username) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersData = prefs.getStringList(_keyUsers) ?? [];

    for (String userDataString in usersData) {
      Map<String, dynamic> userData = jsonDecode(userDataString);
      if (userData['username'] == username) {
        return true;
      }
    }
    return false;
  }

  Future<bool> validateLogin(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> usersData = prefs.getStringList(_keyUsers) ?? [];

    for (String userDataString in usersData) {
      Map<String, dynamic> userData = jsonDecode(userDataString);
      if (userData['username'] == username &&
          userData['password'] == password) {
        return true;
      }
    }
    return false;
  }
}
