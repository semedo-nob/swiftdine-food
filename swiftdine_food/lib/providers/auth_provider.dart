import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import 'dart:convert';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = true;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    loadStoredUser();
  }

  Future<void> loadStoredUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user');
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        _user = User.fromJson(userMap);
      }
    } catch (e) {
      print('Error loading user: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Mock login
      final mockUsers = [
        User(
          id: '1',
          name: 'John Customer',
          email: 'customer@swiftdine.com',
          phone: '+254712345678',
          role: UserRole.customer,
        ),
        User(
          id: '2',
          name: 'Chef Maria',
          email: 'kitchen@swiftdine.com',
          phone: '+254712345679',
          role: UserRole.kitchen,
          businessName: 'Maria\'s Kitchen',
        ),
        User(
          id: '3',
          name: 'Rider James',
          email: 'rider@swiftdine.com',
          phone: '+254712345680',
          role: UserRole.rider,
          isOnline: false,
          vehicleType: 'Bike',
        ),
      ];
      final user = mockUsers.firstWhere(
        (u) => u.email == email && password == 'pass123',
        orElse:
            () => User(id: '', name: '', email: '', role: UserRole.customer),
      );
      if (user.id.isNotEmpty) {
        _user = user;
        await _saveUser(user);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
    String? vehicleType,
    String? businessName,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Mock registration: Check for duplicate email
      final mockUsers = [
        User(
          id: '1',
          name: 'John Customer',
          email: 'customer@swiftdine.com',
          phone: '+254712345678',
          role: UserRole.customer,
        ),
        User(
          id: '2',
          name: 'Chef Maria',
          email: 'kitchen@swiftdine.com',
          phone: '+254712345679',
          role: UserRole.kitchen,
          businessName: 'Maria\'s Kitchen',
        ),
        User(
          id: '3',
          name: 'Rider James',
          email: 'rider@swiftdine.com',
          phone: '+254712345680',
          role: UserRole.rider,
          isOnline: false,
          vehicleType: 'Bike',
        ),
      ];
      if (mockUsers.any((u) => u.email == email)) {
        return false;
      }

      final newUser = User(
        id: 'user-${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        phone: phone,
        role: role,
        isOnline: role == UserRole.rider ? false : null,
        vehicleType: role == UserRole.rider ? vehicleType : null,
        businessName: role == UserRole.kitchen ? businessName : null,
      );

      _user = newUser;
      await _saveUser(newUser);
      notifyListeners();
      return true;
    } catch (e) {
      print('Registration error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    notifyListeners();
  }

  Future<void> toggleOnlineStatus() async {
    if (_user != null && _user!.role == UserRole.rider) {
      _user = User(
        id: _user!.id,
        name: _user!.name,
        email: _user!.email,
        phone: _user!.phone,
        role: _user!.role,
        isOnline: !(_user!.isOnline ?? false),
        vehicleType: _user!.vehicleType,
        businessName: _user!.businessName,
      );
      await _saveUser(_user!);
      notifyListeners();
    }
  }

  Future<void> switchRole(UserRole newRole) async {
    if (_user != null && _user!.role != newRole) {
      try {
        _isLoading = true;
        notifyListeners();

        // Update user with new role, preserving existing data where applicable
        _user = User(
          id: _user!.id,
          name: _user!.name,
          email: _user!.email,
          phone: _user!.phone,
          role: newRole,
          isOnline:
              newRole == UserRole.rider ? (_user!.isOnline ?? false) : null,
          vehicleType: newRole == UserRole.rider ? _user!.vehicleType : null,
          businessName:
              newRole == UserRole.kitchen ? _user!.businessName : null,
        );
        await _saveUser(_user!);
      } catch (e) {
        print('Role switch error: $e');
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(user.toJson()));
  }
}
