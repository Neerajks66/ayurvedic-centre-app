import 'package:flutter/material.dart';
import '../services/api_services.dart';

class LoginProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  String? _token;

  String? get token => _token;

  Future<bool> login(String username, String password) async {
    _token = await _apiService.login(username, password);
    notifyListeners();
    return _token != null;
  }
}
