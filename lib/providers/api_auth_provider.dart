import 'package:flutter/material.dart';
import 'package:hospitaleasy/models/patient.dart';

import '../models/doctor.dart';
import '../services/api/auth_service.dart';

class ApiAuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  // State
  dynamic _currentUser;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  String? _error;

  // Getters
  dynamic get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  String? get error => _error;
  
  // Type-specific getters
  Doctor? get currentDoctor => _currentUser is Doctor ? _currentUser as Doctor : null;
  Patient? get currentPatient => _currentUser is Patient ? _currentUser as Patient : null;
  String? get userType {
    if (_currentUser is Doctor) return 'doctor';
    if (_currentUser is Patient) return 'patient';
    return null;
  }

  // Initialize - check if user is already logged in
  Future<void> initialize() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final loggedIn = await _authService.isLoggedIn();
      if (loggedIn) {
        final isValid = await _authService.validateToken();
        if (isValid) {
          _currentUser = await _authService.getCurrentDoctor();
          _isLoggedIn = true;
        } else {
          await _authService.logout();
          _isLoggedIn = false;
        }
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.login(email, password);
      _currentUser = await _authService.getCurrentDoctor();
      _isLoggedIn = true;
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Doctor login
  Future<bool> loginAsDoctor(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.loginAsDoctor(email, password);
      _currentUser = await _authService.getCurrentDoctor();
      _isLoggedIn = true;
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Patient login
  Future<bool> loginAsPatient(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.loginAsPatient(email, password);
      _currentUser = await _authService.getCurrentPatient();
      _isLoggedIn = true;
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Patient registration
  Future<bool> registerPatient({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String age,
    String? address,
    String? emergencyContact,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _authService.registerPatient(
        name: name,
        email: email,
        password: password,
        phone: phone,
        age: age,
        address: address,
        emergencyContact: emergencyContact,
      );
      _currentUser = await _authService.getCurrentPatient();
      _isLoggedIn = true;
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await _authService.logout();
      _currentUser = null;
      _isLoggedIn = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Test authentication
  Future<bool> testAuth() async {
    try {
      return await _authService.testAuth();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Refresh user data
  Future<void> refreshUser() async {
    try {
      if (_isLoggedIn) {
        _currentUser = await _authService.getCurrentDoctor();
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
