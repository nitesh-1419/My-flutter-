import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String id;
  final String name;
  final String email;
  final bool isPremium;
  User({required this.id, required this.name, required this.email, this.isPremium = false});
}

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString('userId');
    if (id != null) {
      _user = User(
        id: id,
        name: prefs.getString('name') ?? 'User',
        email: prefs.getString('email') ?? '',
        isPremium: prefs.getBool('isPremium') ?? false,
      );
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Mock delay

    // Mock valid login
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', email.hashCode.toString());
    await prefs.setString('name', email.split('@')[0].replaceAll('.', ' ').toUpperCase());
    await prefs.setString('email', email);
    await prefs.setBool('isPremium', false);

    _user = User(
      id: email.hashCode.toString(),
      name: email.split('@')[0].replaceAll('.', ' ').toUpperCase(),
      email: email,
      isPremium: false,
    );

    _isLoading = false;
    notifyListeners();

    return true;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Mock delay

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', email.hashCode.toString());
    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setBool('isPremium', false);

    _user = User(
      id: email.hashCode.toString(),
      name: name,
      email: email,
      isPremium: false,
    );

    _isLoading = false;
    notifyListeners();

    return true;
  }

  Future<bool> upgradeToPremium() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // Mock payment

    if (_user != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isPremium', true);
      // Mock expiry in 30 days
      await prefs.setInt('premiumExpiry', DateTime.now().add(const Duration(days: 30)).millisecondsSinceEpoch ~/ 1000);

      _user = User(
        id: _user!.id,
        name: _user!.name,
        email: _user!.email,
        isPremium: true,
      );

      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _user = null;
    notifyListeners();
  }
}
