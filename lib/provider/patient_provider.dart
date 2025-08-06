import 'package:flutter/material.dart';
import '../services/api_services.dart';
import '../models/patient_model.dart';

class PatientProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<PatientModel> _patients = [];
  bool _isLoading = false;

  List<PatientModel> get patients => _patients;
  bool get isLoading => _isLoading;

  Future<void> fetchPatients(String token) async {
    _isLoading = true;
    notifyListeners();

    _patients = await _apiService.getPatients(token: token);
    _isLoading = false;
    notifyListeners();
  }
}
