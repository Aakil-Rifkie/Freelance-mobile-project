import 'package:shared_preferences/shared_preferences.dart';

import '../models/employee.dart';
import '../services/api_service.dart';

class HelperService {
  final ApiService _apiService = ApiService();

  // GET: /Helpers
  Future<dynamic> getHelpers() async {
    return await _apiService.get('/Helpers', requiredAuthToken: true);
  }

  // POST: /Helpers/GetEmployeeData
  Future<Employee> getEmployeeData(bool isEmail) async {
    // Retrieve employeeId from SharedPreferences
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? employeeId = prefs.getString('employeeId');

    if (employeeId == null || employeeId.isEmpty) {
      throw Exception("Employee ID is not available in SharedPreferences");
    }

    // Create the request body
    final Map<String, dynamic> body = {
      'identifier': employeeId,
      'isEmail': isEmail,
    };

    // Make the API call
    final response = await _apiService.post('/Helpers/GetEmployeeData', body, requiredAuthToken: true);

    // Convert the response into an EmployeeData instance
    return Employee.fromJson(response);
  }

  // GET: /api/Helpers/GenerateProPics
  Future<dynamic> generateProPics() async {
    return await _apiService.get('/Helpers/GenerateProPics', requiredAuthToken: true);
  }

  // POST: /api/Helpers/UploadLeaveFiles
  Future<dynamic> uploadLeaveFiles(Map<String, dynamic> body) async {
    return await _apiService.post('/Helpers/UploadLeaveFiles', body, requiredAuthToken: true);
  }

  // POST: /api/Helpers/SendEmail
  Future<dynamic> sendEmail(Map<String, dynamic> body) async {
    return await _apiService.post('/Helpers/SendEmail', body, requiredAuthToken: true);
  }

  // GET: /api/Helpers/SendOtp/{emailAddress}
  Future<dynamic> sendOtp(String emailAddress) async {
    return await _apiService.get('/Helpers/SendOtp/$emailAddress', requiredAuthToken: true);
  }

  // GET: /api/Helpers/GetAttachmentRequiredLeaveTypes
  Future<dynamic> getAttachmentRequiredLeaveTypes() async {
    return await _apiService.get('/Helpers/GetAttachmentRequiredLeaveTypes', requiredAuthToken: true);
  }
}