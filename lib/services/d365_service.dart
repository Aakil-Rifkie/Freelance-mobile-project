
import 'package:employee_self_service/models/employee.dart';
import 'package:employee_self_service/services/helper_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/payslip.dart';
import '../services/api_service.dart';

class D365Service {
  final ApiService _apiService = ApiService();
  final HelperService _helperService = HelperService();

  // POST: /D365/GetBenefitsInfo
  Future<List<Map<String, dynamic>>> getBenefitsInformation() async {
    // Retrieve employeeId from SharedPreferences
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? employeeId = prefs.getString('employeeId');

    if (employeeId == null || employeeId.isEmpty) {
      throw Exception("Employee ID is not available in SharedPreferences");
    }

    // Get the current time in UTC
    DateTime now = DateTime.now().toUtc();

    // Format it to the desired format
    String activeDate = now.toIso8601String();

    Employee employee = await _helperService.getEmployeeData(false);

    // Create the request body
    final Map<String, dynamic> body = {
      "empId": employeeId,
      "activeDate": activeDate,
      "employeeDataArea": employee.dataAreaName
    };

    final response = await _apiService.post('/D365/GetBenefitsInfo', body,
        requiredAuthToken: true);
    return List<Map<String, dynamic>>.from(response);
  }

  // POST: /D365/GetPayslipInfo
  Future<List<Payslip>> getPayslipInformation(int year, int month) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? employeeId = prefs.getString('employeeId');

    if (employeeId == null || employeeId.isEmpty) {
      throw Exception("Employee ID is not available in SharedPreferences");
    }

    Employee employee = await _helperService.getEmployeeData(false);

    final Map<String, dynamic> body = {
      "empId": employeeId,
      "year": year,
      "month": month,
      "employeeDataArea": employee.dataAreaName,
    };

    final response = await _apiService.post('/D365/GetPayslipInfo', body, requiredAuthToken: true);

    // Parse response into a List<Payslip>
    return List<Payslip>.from((response as List).map((item) => Payslip.fromJson(item)));
  }
}
