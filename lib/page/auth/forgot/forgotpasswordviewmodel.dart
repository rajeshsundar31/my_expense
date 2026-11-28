import 'package:flutter/material.dart';
import 'package:semippu/core/service/api_service.dart';

class ForgotPasswordViewModel extends ChangeNotifier {
  final ApiService _api = ApiService();

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Returns true if the reset request was accepted by the server
  Future<bool> sendResetRequest(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    print("email $email && $password");
    try {
      // Use your real endpoint. Sends JSON (isForm stays false).
      await _api.resetPassword('/auth/reset-password/{$email}', password);
      return true;
    } catch (e) {
      _errorMessage = 'Unexpected error occurred';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
