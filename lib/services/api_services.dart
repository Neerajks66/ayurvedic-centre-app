import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/api_constants.dart';
import '../models/patient_model.dart';

class ApiService {
  Future<String?> login(String username, String password) async {
    final url = Uri.parse(ApiConstants.loginUrl);

    final response = await http.post(
      url,
      body: {'username': username, 'password': password},
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['token'];
    } else {
      return null;
    }
  }

  /// ✅ GET PATIENTS FUNCTION
  Future<List<PatientModel>> getPatients({required String token}) async {
    final url = Uri.parse(ApiConstants.patientListUrl);

    final response = await http.get(
      url,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => PatientModel.fromJson(json)).toList();
    } else {
      print('Patient list fetch failed: ${response.body}');
      return [];
    }
  }
}
